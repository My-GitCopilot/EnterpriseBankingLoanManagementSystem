1. infrastructure require pakcages

Microsoft.EntityFrameworkCore.SqlServer
Microsoft.EntityFrameworkCore.Tools
Microsoft.EntityFrameworkCore.Design



2.  create db entity core entity in infrascture commonds

dotnet ef dbcontext scaffold "Server=.;Database=EnterpriseBankingDB;User Id=sa;Password=admin@123;TrustServerCertificate=True;" Microsoft.EntityFrameworkCore.SqlServer --startup-project ..\EnterpriseBanking.Api --context EnterpriseBankingDbContext --context-dir Persistence --output-dir Persistence\Entities --schema Platform --schema Security --schema Master --schema Organization --use-database-names --no-onconfiguring --force