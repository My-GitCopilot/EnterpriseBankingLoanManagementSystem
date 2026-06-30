using System;
using System.Collections.Generic;

namespace EnterpriseBanking.Infrastructure.Persistence.Entities;

public partial class LoanApplicationStatus
{
    public int LoanApplicationStatusId { get; set; }

    public string StatusCode { get; set; } = null!;

    public string StatusName { get; set; } = null!;

    public string? Description { get; set; }

    public int DisplayOrder { get; set; }

    public bool IsFinalStatus { get; set; }

    public bool IsActive { get; set; }

    public DateTime CreatedOn { get; set; }

    public long? CreatedBy { get; set; }

    public DateTime? ModifiedOn { get; set; }

    public long? ModifiedBy { get; set; }

    public byte[] RowVersion { get; set; } = null!;
}
