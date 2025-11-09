package com.sulake.room.events
{
   public class RoomSpriteMouseEvent
   {
      
      private var _SafeStr_2391:String = "";
      
      private var _SafeStr_9330:String = "";
      
      private var _SafeStr_9408:String = "";
      
      private var _SafeStr_9678:String = "";
      
      private var _SafeStr_9833:Number = 0;
      
      private var _SafeStr_9606:Number = 0;
      
      private var _SafeStr_3723:Number = 0;
      
      private var _SafeStr_3068:Number = 0;
      
      private var _ctrlKey:Boolean = false;
      
      private var _altKey:Boolean = false;
      
      private var _shiftKey:Boolean = false;
      
      private var _SafeStr_9923:Boolean = false;
      
      private var _SafeStr_9461:int = 0;
      
      private var _SafeStr_9673:int = 0;
      
      public function RoomSpriteMouseEvent(param1:String, param2:String, param3:String, param4:String, param5:Number, param6:Number, param7:Number = 0, param8:Number = 0, param9:Boolean = false, param10:Boolean = false, param11:Boolean = false, param12:Boolean = false)
      {
         super();
         _SafeStr_2391 = param1;
         _SafeStr_9330 = param2;
         _SafeStr_9408 = param3;
         _SafeStr_9678 = param4;
         _SafeStr_9833 = param5;
         _SafeStr_9606 = param6;
         _SafeStr_3723 = param7;
         _SafeStr_3068 = param8;
         _ctrlKey = param9;
         _altKey = param10;
         _shiftKey = param11;
         _SafeStr_9923 = param12;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get eventId() : String
      {
         return _SafeStr_9330;
      }
      
      public function get canvasId() : String
      {
         return _SafeStr_9408;
      }
      
      public function get spriteTag() : String
      {
         return _SafeStr_9678;
      }
      
      public function get screenX() : Number
      {
         return _SafeStr_9833;
      }
      
      public function get screenY() : Number
      {
         return _SafeStr_9606;
      }
      
      public function get localX() : Number
      {
         return _SafeStr_3723;
      }
      
      public function get localY() : Number
      {
         return _SafeStr_3068;
      }
      
      public function get ctrlKey() : Boolean
      {
         return _ctrlKey;
      }
      
      public function get altKey() : Boolean
      {
         return _altKey;
      }
      
      public function get shiftKey() : Boolean
      {
         return _shiftKey;
      }
      
      public function get buttonDown() : Boolean
      {
         return _SafeStr_9923;
      }
      
      public function get spriteOffsetX() : int
      {
         return _SafeStr_9461;
      }
      
      public function set spriteOffsetX(param1:int) : void
      {
         _SafeStr_9461 = param1;
      }
      
      public function get spriteOffsetY() : int
      {
         return _SafeStr_9673;
      }
      
      public function set spriteOffsetY(param1:int) : void
      {
         _SafeStr_9673 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_3068 = "_-y1Y"
 * @identifier _SafeStr_3723 = "_-922"
 * @identifier _SafeStr_9330 = "_-N1B"
 * @identifier _SafeStr_9408 = "_-z1T"
 * @identifier _SafeStr_9461 = "_-b1K"
 * @identifier _SafeStr_9606 = "_-m1p"
 * @identifier _SafeStr_9673 = "_-526"
 * @identifier _SafeStr_9678 = "_-T6"
 * @identifier _SafeStr_9833 = "_-Q1F"
 * @identifier _SafeStr_9923 = "_-o16"
 */
