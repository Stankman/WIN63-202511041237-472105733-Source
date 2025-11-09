package com.sulake.core.communication
{
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.connection._SafeCls_5965;
   import com.sulake.core.communication.connection._SafeCls_60;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4298 extends _SafeCls_54 implements _SafeCls_82, _SafeCls_75
   {
      
      private var _SafeStr_7660:Array;
      
      public function _SafeCls_4298(param1:_SafeCls_65, param2:uint = 0)
      {
         super(param1,param2);
         _SafeStr_7660 = [];
         registerUpdateReceiver(this,0);
      }
      
      override public function dispose() : void
      {
         removeUpdateReceiver(this);
         for each(var _loc1_ in _SafeStr_7660)
         {
            _loc1_.dispose();
         }
         _SafeStr_7660 = null;
         super.dispose();
      }
      
      public function createConnection(param1:_SafeCls_60 = null) : IConnection
      {
         var _loc2_:IConnection = new _SafeCls_5965(this,param1);
         _SafeStr_7660.push(_loc2_);
         return _loc2_;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:int = 0;
         var _loc3_:IConnection = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_7660.length)
         {
            _loc3_ = _SafeStr_7660[_loc2_];
            _loc3_.processReceivedData();
            if(disposed)
            {
               return;
            }
            if(_loc3_.disposed)
            {
               _SafeStr_7660.splice(_loc2_,1);
            }
            else
            {
               _loc2_++;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_60 = "_-zI"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_82 = "_-016"
 * @identifier _SafeCls_4298 = "_-H2t"
 * @identifier _SafeCls_5965 = "_-Zk"
 * @identifier _SafeStr_7660 = "_-128"
 */
