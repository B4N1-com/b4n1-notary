using B4n1.Notary;

var r = new NotaryClient().License("status");
if (!r.Ok)
{
    throw new System.Exception(r.Stderr);
}
System.Console.WriteLine("ok");
