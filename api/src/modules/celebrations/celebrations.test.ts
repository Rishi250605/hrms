import { describe, expect, it } from 'vitest';
import { fallsOn } from './service.js';

describe('fallsOn', () => {
  it('matches month and day in any year', () => {
    expect(fallsOn('1990-12-16', '2026-12-16')).toBe(true);
    expect(fallsOn('1990-12-17', '2026-12-16')).toBe(false);
  });
  it('celebrates Feb 29 on Feb 28 in non-leap years', () => {
    expect(fallsOn('1992-02-29', '2027-02-28')).toBe(true);
    expect(fallsOn('1992-02-29', '2028-02-28')).toBe(false);
    expect(fallsOn('1992-02-29', '2028-02-29')).toBe(true);
  });
});
