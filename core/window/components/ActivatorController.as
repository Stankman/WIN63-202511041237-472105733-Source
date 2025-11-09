package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.geom.Rectangle;
   
   public class ActivatorController extends ContainerController
   {
      
      protected var _SafeStr_7902:_SafeCls_5959;
      
      public function ActivatorController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_5966) : Boolean
      {
         if(param2.type == "WE_CHILD_ACTIVATED")
         {
            setActiveChild(param1 as _SafeCls_5959);
         }
         else if(param2.type == "WE_PARENT_ACTIVATED")
         {
            return true;
         }
         return super.update(param1,param2);
      }
      
      public function getActiveChild() : _SafeCls_5959
      {
         return _SafeStr_7902;
      }
      
      public function setActiveChild(param1:_SafeCls_5959) : _SafeCls_5959
      {
         if(param1.parent != this)
         {
            do
            {
               param1 = param1.parent;
               if(param1 == null)
               {
                  throw new Error("Window passed to activator is not a child!");
               }
            }
            while(param1.parent != this);
            
         }
         var _loc2_:_SafeCls_5959 = _SafeStr_7902;
         if(_SafeStr_7902 != param1)
         {
            if(_SafeStr_7902 != null)
            {
               if(!_SafeStr_7902.disposed)
               {
                  _SafeStr_7902.deactivate();
               }
            }
            _SafeStr_7902 = param1;
            if(getChildIndex(param1) != numChildren - 1)
            {
               setChildIndex(param1,numChildren - 1);
            }
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_7902 = "_-A1v"
 */
