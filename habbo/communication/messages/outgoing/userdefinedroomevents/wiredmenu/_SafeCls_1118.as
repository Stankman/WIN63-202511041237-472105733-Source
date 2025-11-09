package com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1118 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_2133:Array = [];
      
      public function _SafeCls_1118(param1:Dictionary)
      {
         super();
         if(param1 == null)
         {
            _SafeStr_2133.push(0);
            return;
         }
         var _loc2_:int = 0;
         for(var _loc4_ in param1)
         {
            _loc2_ += 1;
         }
         _SafeStr_2133.push(_loc2_);
         for(var _loc3_ in param1)
         {
            var _loc5_:int = int(param1[_loc3_]);
            _SafeStr_2133.push(_loc3_);
            _SafeStr_2133.push(0);
         }
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_2133;
      }
      
      public function dispose() : void
      {
         _SafeStr_2133 = null;
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_1118 = "_-dZ"
 * @identifier _SafeStr_2133 = "_-B0"
 */
