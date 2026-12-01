// Generated Code Do Not Modify
// 
// To change this license header, choose License Headers in Project Properties. 
// To change this template file, choose Tools | Templates 
// and open the template in the editor.  
namespace AllBinary
{

    public class JTreeInterfaceFactory
    {
        public JTreeInterface jTreeInterface;
        public static JTreeInterfaceFactory instance;

        static this()
        {
            JTreeInterfaceFactory.instance = new JTreeInterfaceFactory();
        }

        public this()
        {
        }
    

        public static JTreeInterfaceFactory getInstance()
        {
        return JTreeInterfaceFactory.instance;
        }
    

        public virtual void set(JTreeInterface jTreeInterface)
        {
        this.jTreeInterface = jTreeInterface;
        }
    

        public virtual JTreeInterface getJTreeInterface()
        {
        return this.jTreeInterface;
        }
    }
}

