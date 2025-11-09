package com.sulake.habbo.room.object.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class _SafeCls_2098 extends _SafeCls_2043 implements IStuffData
   {
      
      public static const FORMAT_KEY:int = 5;
      
      private static const STATE_DEFAULT_INDEX:int = 0;
      
      private var _SafeStr_2158:Array = [];
      
      public function _SafeCls_2098()
      {
         super();
      }
      
      override public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         _SafeStr_2158 = [];
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            var _loc4_:int = param1.readInteger();
            _SafeStr_2158.push(0);
            _loc3_++;
         }
         super.initializeFromIncomingMessage(param1);
      }
      
      override public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         super.initializeFromRoomObjectModel(param1);
         _SafeStr_2158 = param1.getNumberArray("furniture_data");
      }
      
      override public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         super.writeRoomObjectModel(param1);
         param1.setNumber("furniture_data_format",5);
         param1.setNumberArray("furniture_data",_SafeStr_2158);
      }
      
      override public function getLegacyString() : String
      {
         if(!_SafeStr_2158)
         {
            return "";
         }
         return _SafeStr_2158[0];
      }
      
      public function getValue(param1:int) : int
      {
         if(_SafeStr_2158 && param1 < _SafeStr_2158.length)
         {
            return _SafeStr_2158[param1];
         }
         return -1;
      }
      
      public function setArray(param1:Array) : void
      {
         _SafeStr_2158 = param1;
      }
      
      override public function compare(param1:IStuffData) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_2098 = param1 as _SafeCls_2098;
         if(!_loc2_)
         {
            return false;
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2158.length)
         {
            if(_loc3_ != 0)
            {
               if(_SafeStr_2158[_loc3_] != _loc2_.getValue(_loc3_))
               {
                  return false;
               }
            }
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2043 = "_-72W"
 * @identifier _SafeCls_2098 = "_-41v"
 * @identifier _SafeStr_2158 = "_-G1A"
 */
