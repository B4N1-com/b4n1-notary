package main
import ("fmt";"os";"os/exec";"path/filepath")
func main(){
  bin:="/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
  tmp,err:=os.MkdirTemp("","ex-"); if err!=nil{fmt.Fprintln(os.Stderr,err);os.Exit(1)}
  defer os.RemoveAll(tmp)
  os.WriteFile(tmp+"/f.txt",[]byte("hello"),0644)
  if out,e:=exec.Command(bin,"stamp","--path",tmp).CombinedOutput(); e!=nil{fmt.Fprintln(os.Stderr,e,string(out));os.Exit(1)}
  // find proof file
  var proof string
  filepath.Walk(tmp,func(p string,info os.FileInfo,err error)error{if err==nil && !info.IsDir() && (len(p)>11 && p[len(p)-11:]==".b4n1-proof"){proof=p};return nil})
  out,err:=exec.Command(bin,"verify","--path",tmp,"--proof",proof).CombinedOutput()
  if err!=nil{fmt.Fprintln(os.Stderr,err,string(out));os.Exit(1)}
  fmt.Print(string(out)[:min(len(string(out)),200)])
  fmt.Println("\nOK")
}
func min(a,b int)int{if a<b{return a};return b}
