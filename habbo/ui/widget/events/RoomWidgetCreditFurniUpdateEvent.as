package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetCreditFurniUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_CREDIT_FURNI:String = "RWCFUE_CREDIT_FURNI_UPDATE";
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_9653:Number;
      
      private var _SafeStr_9033:Boolean;
      
      public function RoomWidgetCreditFurniUpdateEvent(param1:String, param2:int, param3:Number, param4:Boolean, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_9653 = param3;
         _SafeStr_2599 = param2;
         _SafeStr_9033 = param4;
      }
      
      public function get creditValue() : Number
      {
         return _SafeStr_9653;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get isNftCredit() : Boolean
      {
         return _SafeStr_9033;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_9033 = "_-p1d"
 * @identifier _SafeStr_9653 = "_-w1U"
 */
