package com.sulake.habbo.room.object.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.room.*;
   import com.sulake.habbo.room.object.*;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class MapStuffData extends _SafeCls_2043 implements IStuffData
   {
      
      public static const FORMAT_KEY:int = 1;
      
      private static const STATE_DEFAULT_KEY:String = "state";
      
      private static const _SafeStr_4010:String = "rarity";
      
      private var _SafeStr_2158:_SafeCls_58;
      
      public function MapStuffData(param1:_SafeCls_58 = null)
      {
         super();
         if(param1)
         {
            _SafeStr_2158 = param1;
         }
      }
      
      override public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         _SafeStr_2158 = new _SafeCls_58();
         var _loc2_:int = param1.readInteger();
         var _loc3_:int = 0;
         while(0 < _loc2_)
         {
            var _loc5_:String = param1.readString();
            var _loc4_:String = param1.readString();
            _SafeStr_2158.add(null,null);
            _loc3_++;
         }
         super.initializeFromIncomingMessage(param1);
      }
      
      override public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         super.initializeFromRoomObjectModel(param1);
         _SafeStr_2158 = param1.getStringToStringMap("furniture_data");
      }
      
      override public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         super.writeRoomObjectModel(param1);
         param1.setNumber("furniture_data_format",1);
         param1.setStringToStringMap("furniture_data",_SafeStr_2158);
      }
      
      override public function getLegacyString() : String
      {
         if(_SafeStr_2158 && _SafeStr_2158.getValue("state") != null)
         {
            return _SafeStr_2158["state"];
         }
         return "";
      }
      
      public function getValue(param1:String) : String
      {
         return _SafeStr_2158[param1];
      }
      
      override public function compare(param1:IStuffData) : Boolean
      {
         return false;
      }
      
      override public function get rarityLevel() : int
      {
         var _loc1_:String = _SafeStr_2158["rarity"];
         if(_loc1_)
         {
            return int(_loc1_);
         }
         return -1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2043 = "_-72W"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_4010 = "_-u1N"
 */
