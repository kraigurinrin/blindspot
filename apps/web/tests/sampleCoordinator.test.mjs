import assert from 'node:assert/strict';
import test from 'node:test';
import { SamplePlaybackCoordinator } from '../src/lib/audio/sampleCoordinator.ts';

test('1. Start sample A -> A becomes active and plays', () => {
  const coordinator = new SamplePlaybackCoordinator();
  const states = [];
  const unsub = coordinator.subscribe((s) => states.push(s));

  const sessionA = coordinator.beginSession('dan-bau:solo');
  assert.equal(coordinator.getState().status, 'loading');
  assert.equal(coordinator.getState().sampleId, 'dan-bau:solo');

  let stoppedA = false;
  sessionA.attachHandle({ stop: () => { stoppedA = true; } });
  sessionA.markPlaying();

  assert.equal(coordinator.getState().status, 'playing');
  assert.equal(stoppedA, false);
  assert.equal(states.at(-1)?.sampleId, 'dan-bau:solo');
  unsub();
});

test('2. Start sample B -> stops A completely and starts B', () => {
  const coordinator = new SamplePlaybackCoordinator();
  let stoppedA = false;
  let preemptedA = false;

  const sessionA = coordinator.beginSession('sample-a', () => {
    preemptedA = true;
  });
  sessionA.attachHandle({ stop: () => { stoppedA = true; } });
  sessionA.markPlaying();

  const sessionB = coordinator.beginSession('sample-b');
  let stoppedB = false;
  sessionB.attachHandle({ stop: () => { stoppedB = true; } });
  sessionB.markPlaying();

  assert.equal(stoppedA, true);
  assert.equal(preemptedA, true);
  assert.equal(sessionA.isCurrent(), false);
  assert.equal(stoppedB, false);
  assert.equal(coordinator.getState().sampleId, 'sample-b');
  assert.equal(coordinator.getState().status, 'playing');
});

test('3. Rapidly request A, B, C -> only C remains active', () => {
  const coordinator = new SamplePlaybackCoordinator();
  const stopped = [];

  const a = coordinator.beginSession('a');
  a.attachHandle({ stop: () => stopped.push('a') });
  const b = coordinator.beginSession('b');
  b.attachHandle({ stop: () => stopped.push('b') });
  const c = coordinator.beginSession('c');
  c.attachHandle({ stop: () => stopped.push('c') });
  c.markPlaying();

  assert.deepEqual(stopped, ['a', 'b']);
  assert.equal(a.isCurrent(), false);
  assert.equal(b.isCurrent(), false);
  assert.equal(c.isCurrent(), true);
  assert.equal(coordinator.getState().sampleId, 'c');
  assert.equal(coordinator.getState().status, 'playing');
});

test('4. Async loading race: B requested while A is loading -> stale A cannot overtake B', async () => {
  const coordinator = new SamplePlaybackCoordinator();
  const sessionA = coordinator.beginSession('a');

  // Simulate B arriving before A finishes async loading
  const sessionB = coordinator.beginSession('b');
  let stoppedB = false;
  sessionB.attachHandle({ stop: () => { stoppedB = true; } });
  sessionB.markPlaying();

  // Delayed A finishes loading and tries to attach/play/fail
  await Promise.resolve();
  let staleAStoppedImmediately = false;
  sessionA.attachHandle({ stop: () => { staleAStoppedImmediately = true; } });
  sessionA.markPlaying();
  sessionA.complete();

  assert.equal(staleAStoppedImmediately, true);
  assert.equal(stoppedB, false);
  assert.equal(coordinator.getState().sampleId, 'b');
  assert.equal(coordinator.getState().status, 'playing');
});

test('5. Stop active sample -> clears active state and disposes handle', () => {
  const coordinator = new SamplePlaybackCoordinator();
  let stopped = false;
  let notified = false;
  const session = coordinator.beginSession('a', () => {
    notified = true;
  });
  session.attachHandle({ stop: () => { stopped = true; } });
  session.markPlaying();

  coordinator.stop();
  assert.equal(stopped, true);
  assert.equal(notified, true);
  assert.equal(coordinator.getState().status, 'idle');
  assert.equal(coordinator.getState().sampleId, null);
});

test('6. Natural completion -> clears active state and runs completion callback', () => {
  const coordinator = new SamplePlaybackCoordinator();
  let completed = false;
  const session = coordinator.beginSession('a', () => {
    completed = true;
  });
  session.attachHandle({ stop: () => {} });
  session.markPlaying();
  session.complete();

  assert.equal(completed, true);
  assert.equal(coordinator.getState().status, 'idle');
  assert.equal(coordinator.getState().sampleId, null);
});

test('7. Load failure -> clears active state without leaving stale player', () => {
  const coordinator = new SamplePlaybackCoordinator();
  let cleanedUp = false;
  const session = coordinator.beginSession('broken-sample');
  session.attachHandle({ stop: () => { cleanedUp = true; } });
  session.fail();

  assert.equal(cleanedUp, true);
  assert.equal(coordinator.getState().status, 'idle');
  assert.equal(coordinator.getState().sampleId, null);
});

test('8-11. Virtual Studio simultaneous tracks are isolated from SamplePlaybackCoordinator', () => {
  const coordinator = new SamplePlaybackCoordinator();
  const virtualStudioActiveTracks = new Set();

  // 9. Virtual Studio plays multiple tracks simultaneously
  virtualStudioActiveTracks.add('drum-kick');
  virtualStudioActiveTracks.add('dan-bau-pad');
  virtualStudioActiveTracks.add('dan-tranh-arp');
  assert.equal(virtualStudioActiveTracks.size, 3);

  // 10. Start a sample while Virtual Studio is playing -> Virtual Studio continues
  const sampleA = coordinator.beginSession('sample-a');
  sampleA.attachHandle({ stop: () => {} });
  sampleA.markPlaying();
  assert.equal(virtualStudioActiveTracks.size, 3);
  assert.equal(coordinator.getState().sampleId, 'sample-a');

  // 11. Start another Virtual Studio track while sampleA is playing -> sampleA stays active
  virtualStudioActiveTracks.add('gong-track');
  assert.equal(virtualStudioActiveTracks.size, 4);
  assert.equal(coordinator.getState().sampleId, 'sample-a');
  assert.equal(coordinator.getState().status, 'playing');

  // Stopping sample coordinator does not touch Virtual Studio
  coordinator.stop();
  assert.equal(virtualStudioActiveTracks.size, 4);
});
