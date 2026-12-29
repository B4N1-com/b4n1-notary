package main
import ("fmt";"os";"os/exec")
func main(){
  bin:="/home/b4n1/B4N1-Frameworks/private-repos/b4n1-notary/target/release/b4n1-notary"
  out,err:=exec.Command(bin,"--help").CombinedOutput()
  if err!=nil{fmt.Fprintln(os.Stderr,err,string(out));os.Exit(1)}
  fmt.Println("help length:",len(out))
  fmt.Println("OK")
}
