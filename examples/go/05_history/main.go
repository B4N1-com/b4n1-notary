package main
import ("fmt";"os";"os/exec")
func main(){
  bin:="/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
  tmp,err:=os.MkdirTemp("","ex-"); if err!=nil{fmt.Fprintln(os.Stderr,err);os.Exit(1)}
  defer os.RemoveAll(tmp)
  os.WriteFile(tmp+"/f.txt",[]byte("hello"),0644)
  exec.Command(bin,"stamp","--path",tmp).Run()
  out,err:=exec.Command(bin,"history","--path",tmp).CombinedOutput()
  if err!=nil{fmt.Fprintln(os.Stderr,err,string(out));os.Exit(1)}
  fmt.Print(string(out)[:min(len(string(out)),200)])
  fmt.Println("\nOK")
}
func min(a,b int)int{if a<b{return a};return b}
