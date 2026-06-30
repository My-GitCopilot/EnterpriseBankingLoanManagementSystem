using System;
using System.Collections.Generic;

namespace EnterpriseBanking.Infrastructure.Persistence.Entities;

public partial class NumberSequence
{
    public long NumberSequenceId { get; set; }

    public long TenantId { get; set; }

    public string SequenceCode { get; set; } = null!;

    public string? Prefix { get; set; }

    public long CurrentValue { get; set; }

    public int IncrementBy { get; set; }

    public int PaddingLength { get; set; }

    public string ResetPolicy { get; set; } = null!;

    public DateOnly? LastResetDate { get; set; }

    public bool IsActive { get; set; }

    public DateTime CreatedOn { get; set; }

    public long? CreatedBy { get; set; }

    public DateTime? ModifiedOn { get; set; }

    public long? ModifiedBy { get; set; }

    public byte[] RowVersion { get; set; } = null!;
}
