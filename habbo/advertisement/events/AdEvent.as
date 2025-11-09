package com.sulake.habbo.advertisement.events
{
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class AdEvent extends Event
   {
      
      public static const ROOM_AD_IMAGE_LOADED:String = "AE_ROOM_AD_IMAGE_LOADED";
      
      public static const ROOM_AD_IMAGE_LOADING_FAILED:String = "AE_ROOM_AD_IMAGE_LOADING_FAILED";
      
      public static const ROOM_AD_SHOW:String = "AE_ROOM_AD_SHOW";
      
      private var _SafeStr_2940:BitmapData;
      
      private var _SafeStr_2585:int;
      
      private var _SafeStr_2685:String;
      
      private var _SafeStr_8779:String;
      
      private var _SafeStr_9832:BitmapData;
      
      private var _SafeStr_9690:BitmapData;
      
      private var _SafeStr_2599:int;
      
      private var _SafeStr_3189:int;
      
      public function AdEvent(param1:String, param2:int, param3:BitmapData = null, param4:String = "", param5:String = "", param6:BitmapData = null, param7:BitmapData = null, param8:int = -1, param9:int = -1, param10:Boolean = false, param11:Boolean = false)
      {
         super(param1,param10,param11);
         _SafeStr_2940 = param3;
         _SafeStr_2585 = param2;
         _SafeStr_2685 = param4;
         _SafeStr_8779 = param5;
         _SafeStr_9832 = param6;
         _SafeStr_9690 = param7;
         _SafeStr_2599 = param8;
         _SafeStr_3189 = param9;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_2940;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_2585;
      }
      
      public function get imageUrl() : String
      {
         return _SafeStr_2685;
      }
      
      public function get clickUrl() : String
      {
         return _SafeStr_8779;
      }
      
      public function get adWarningL() : BitmapData
      {
         return _SafeStr_9832;
      }
      
      public function get adWarningR() : BitmapData
      {
         return _SafeStr_9690;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_2599;
      }
      
      public function get objectCategory() : int
      {
         return _SafeStr_3189;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2585 = "_-s1W"
 * @identifier _SafeStr_2599 = "_-b1d"
 * @identifier _SafeStr_2685 = "_-lD"
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_3189 = "_-L1E"
 * @identifier _SafeStr_8779 = "_-uu"
 * @identifier _SafeStr_9690 = "_-R1K"
 * @identifier _SafeStr_9832 = "_-q10"
 */
