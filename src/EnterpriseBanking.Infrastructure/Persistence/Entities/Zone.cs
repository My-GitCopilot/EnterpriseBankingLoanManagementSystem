using System;
using System.Collections.Generic;

namespace EnterpriseBanking.Infrastructure.Persistence.Entities;

public partial class Zone
{
    public long ZoneId { get; set; }

    public long RegionId { get; set; }

    public string ZoneCode { get; set; } = null!;

    public string ZoneName { get; set; } = null!;

    public string? Description { get; set; }

    public bool IsActive { get; set; }

    public DateTime CreatedOn { get; set; }

    public long? CreatedBy { get; set; }

    public DateTime? ModifiedOn { get; set; }

    public long? ModifiedBy { get; set; }

    public byte[] RowVersion { get; set; } = null!;

    public virtual ICollection<Branch> Branches { get; set; } = new List<Branch>();

    public virtual Region Region { get; set; } = null!;
}
