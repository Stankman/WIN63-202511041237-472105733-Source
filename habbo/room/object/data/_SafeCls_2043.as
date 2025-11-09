package com.sulake.habbo.room.object.data
{
   import _SafePkg_2117.JSONDecoder;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.IRoomObjectModelController;
   
   public class _SafeCls_2043 implements IStuffData
   {
      
      private var _SafeStr_2759:int;
      
      private var _uniqueSerialNumber:int = 0;
      
      private var _SafeStr_2264:int = 0;
      
      public function _SafeCls_2043()
      {
         super();
      }
      
      public function set flags(param1:int) : void
      {
         _SafeStr_2759 = param1;
      }
      
      public function initializeFromIncomingMessage(param1:IMessageDataWrapper) : void
      {
         if((_SafeStr_2759 & 0x0100) > 0)
         {
            _uniqueSerialNumber = param1.readInteger();
            _SafeStr_2264 = param1.readInteger();
         }
      }
      
      public function initializeFromRoomObjectModel(param1:IRoomObjectModel) : void
      {
         _uniqueSerialNumber = param1.getNumber("furniture_unique_serial_number");
         _SafeStr_2264 = param1.getNumber("furniture_unique_edition_size");
      }
      
      public function writeRoomObjectModel(param1:IRoomObjectModelController) : void
      {
         param1.setNumber("furniture_unique_serial_number",_uniqueSerialNumber);
         param1.setNumber("furniture_unique_edition_size",_SafeStr_2264);
      }
      
      public function get uniqueSerialNumber() : int
      {
         return _uniqueSerialNumber;
      }
      
      public function get uniqueSeriesSize() : int
      {
         return _SafeStr_2264;
      }
      
      public function set uniqueSerialNumber(param1:int) : void
      {
         _uniqueSerialNumber = param1;
      }
      
      public function set uniqueSeriesSize(param1:int) : void
      {
         _SafeStr_2264 = param1;
      }
      
      public function getLegacyString() : String
      {
         return "";
      }
      
      public function compare(param1:IStuffData) : Boolean
      {
         return false;
      }
      
      public function get rarityLevel() : int
      {
         return -1;
      }
      
      public function get state() : int
      {
         var _loc1_:Number = Number(getLegacyString());
         return isNaN(_loc1_) ? -1 : int(_loc1_);
      }
      
      public function getJSONValue(param1:String) : String
      {
         var _loc2_:* = null;
         try
         {
            return new JSONDecoder(getLegacyString(),true).getValue()[param1];
         }
         catch(error:Error)
         {
            var _loc5_:String = "";
         }
         return _loc5_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2043 = "_-72W"
 * @identifier _SafePkg_2117 = "_-ir"
 * @identifier _SafeStr_2264 = "_-S10"
 * @identifier _SafeStr_2759 = "_-hJ"
 */
