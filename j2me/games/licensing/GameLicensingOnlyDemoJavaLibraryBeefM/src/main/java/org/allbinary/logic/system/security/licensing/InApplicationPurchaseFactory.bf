// Generated Code Do Not Modify
// 
// To change this license header, choose License Headers in Project Properties. 
// To change this template file, choose Tools | Templates 
// and open the template in the editor.  
namespace AllBinary
{

    public class InApplicationPurchaseFactory
    {
        public static InApplicationPurchaseFactory instance;

        static this()
        {
            InApplicationPurchaseFactory.instance = new InApplicationPurchaseFactory();
        }
    

        public static InApplicationPurchaseFactory getInstance()
        {
        return InApplicationPurchaseFactory.instance;
        }
    

        public this()
        {
        }
    

        public virtual void init(Object anyType, Object stateObject)
        {
        }
    

        public virtual void onCreate(Object anyType, Object stateObject)
        {
        }
    

        public virtual void onStart()
        {
        }
    

        public virtual void onResult(int32 requestCode, int32 resultCode, Object data)
        {
        }
    

        public virtual void onSaveState(Object anyType)
        {
        }
    

        public virtual void onStop()
        {
        }
    

        public virtual void onDestroy()
        {
        }
    

        public virtual void purchase(LockableFeature lockableFeature)
        {
        }
    

        public virtual bool isPurchased(LockableFeature lockableFeature)
        {
        return false;
        }
    

        public virtual void add(LockableFeature lockableFeature)
        {
        }
    

        public virtual String getUserName()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual bool isEnabled()
        {
        return false;
        }
    }
}

