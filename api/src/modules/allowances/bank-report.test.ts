import { describe, expect, it } from 'vitest';
import { classifyBankDetails } from './bank-report.js';

describe('classifyBankDetails', () => {
  it('splits by IFSC and reports what is missing or invalid', () => {
    expect(classifyBankDetails('123456789012', 'IOBA0001234')).toMatchObject({ format: 'APW', issues: [] });
    expect(classifyBankDetails('123456789012', ' ioba0001234 ')).toMatchObject({ format: 'APW', ifsc: 'IOBA0001234' });
    expect(classifyBankDetails('123456789012', 'SBIN0001234')).toMatchObject({ format: 'APO', issues: [] });
    expect(classifyBankDetails(null, null)).toMatchObject({ format: null, issues: ['MISSING_ACCOUNT', 'MISSING_IFSC'] });
    expect(classifyBankDetails('12AB', 'IOBA1234')).toMatchObject({ format: null, issues: ['INVALID_ACCOUNT', 'INVALID_IFSC'] });
  });
});
