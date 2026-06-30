using System;
using System.Collections.Generic;

namespace EnterpriseBanking.Infrastructure.Persistence.Entities;

public partial class Country
{
    public int CountryId { get; set; }

    public string CountryCode { get; set; } = null!;

    public string CountryCode3 { get; set; } = null!;

    public string CountryName { get; set; } = null!;

    public string? ISDCode { get; set; }

    public bool IsActive { get; set; }

    public DateTime CreatedOn { get; set; }

    public long? CreatedBy { get; set; }

    public DateTime? ModifiedOn { get; set; }

    public long? ModifiedBy { get; set; }

    public byte[] RowVersion { get; set; } = null!;

    public virtual ICollection<Branch> Branches { get; set; } = new List<Branch>();

    public virtual ICollection<State> States { get; set; } = new List<State>();
}
