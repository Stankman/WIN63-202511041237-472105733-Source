package com.sulake.habbo.ui.widget.events
{
   import flash.display.BitmapData;
   
   public class RoomWidgetPetFigureUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const PET_FIGURE_UPDATE:String = "RWPIUE_PET_FIGURE_UPDATE";
      
      private var _SafeStr_2601:int;
      
      private var _SafeStr_2940:BitmapData;
      
      public function RoomWidgetPetFigureUpdateEvent(param1:int, param2:BitmapData, param3:Boolean = false, param4:Boolean = false)
      {
         super("RWPIUE_PET_FIGURE_UPDATE",param3,param4);
         _SafeStr_2601 = param1;
         _SafeStr_2940 = param2;
      }
      
      public function get petId() : int
      {
         return _SafeStr_2601;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_2940;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2601 = "_-Zd"
 * @identifier _SafeStr_2940 = "_-41T"
 */
