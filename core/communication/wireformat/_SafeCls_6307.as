package com.sulake.core.communication.wireformat
{
   import com.hurlant.util._SafeCls_57;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import flash.utils.ByteArray;
   
   [SecureSWF(rename="true")]
   internal final class _SafeCls_6307 implements IMessageDataWrapper
   {
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2158:ByteArray;
      
      public function _SafeCls_6307(param1:int, param2:ByteArray)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_2158 = param2;
      }
      
      public function getID() : int
      {
         return _SafeStr_2485;
      }
      
      public function readString() : String
      {
         return _SafeStr_2158.readUTF();
      }
      
      public function readInteger() : int
      {
         return _SafeStr_2158.readInt();
      }
      
      public function readLong() : Number
      {
         var _loc2_:uint = _SafeStr_2158.readUnsignedInt();
         var _loc3_:uint = _SafeStr_2158.readUnsignedInt();
         var _loc1_:* = !!(_loc2_ & 0x80000000);
         if(_loc1_)
         {
            _loc2_ = uint(~_loc2_ & 0x7FFFFFFF);
            _loc3_ = uint(~_loc3_ + 1);
            if(_loc3_ == 0)
            {
               _loc2_ += 1;
            }
         }
         var _loc4_:Number = _loc2_ * 4294967296 + _loc3_;
         if(_loc1_)
         {
            _loc4_ = -_loc4_;
         }
         return _loc4_;
      }
      
      public function readBoolean() : Boolean
      {
         return _SafeStr_2158.readBoolean();
      }
      
      public function readShort() : int
      {
         return _SafeStr_2158.readShort();
      }
      
      public function readByte() : int
      {
         return _SafeStr_2158.readByte();
      }
      
      public function readFloat() : Number
      {
         return _SafeStr_2158.readFloat();
      }
      
      public function readDouble() : Number
      {
         return _SafeStr_2158.readDouble();
      }
      
      public function get bytesAvailable() : uint
      {
         return _SafeStr_2158.bytesAvailable;
      }
      
      public function toString() : String
      {
         return "id=" + _SafeStr_2485 + ", pos=" + _SafeStr_2158.position + ", data=" + _SafeCls_57.fromArray(_SafeStr_2158,true);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_57 = "_-j1U"
 * @identifier _SafeCls_6307 = "_-n1D"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_2485 = "_-O1N"
 */
