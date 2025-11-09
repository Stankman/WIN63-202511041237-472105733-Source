package com.sulake.habbo.notifications.feed.data
{
   import flash.display.BitmapData;
   
   public class GenericNotificationItemData
   {
      
      private var _SafeStr_2752:String;
      
      private var _SafeStr_3021:int;
      
      private var _SafeStr_2525:String;
      
      private var _SafeStr_10021:BitmapData;
      
      private var _SafeStr_7264:BitmapData;
      
      private var _SafeStr_9295:String;
      
      private var _SafeStr_9847:String;
      
      public function GenericNotificationItemData()
      {
         super();
      }
      
      public function get title() : String
      {
         return _SafeStr_2752;
      }
      
      public function get timeStamp() : int
      {
         return _SafeStr_3021;
      }
      
      public function get description() : String
      {
         return _SafeStr_2525;
      }
      
      public function get decorationImage() : BitmapData
      {
         return _SafeStr_10021;
      }
      
      public function get iconImage() : BitmapData
      {
         return _SafeStr_7264;
      }
      
      public function get buttonAction() : String
      {
         return _SafeStr_9295;
      }
      
      public function get buttonCaption() : String
      {
         return _SafeStr_9847;
      }
      
      public function set title(param1:String) : void
      {
         _SafeStr_2752 = param1;
      }
      
      public function set timeStamp(param1:int) : void
      {
         _SafeStr_3021 = param1;
      }
      
      public function set description(param1:String) : void
      {
         _SafeStr_2525 = param1;
      }
      
      public function set decorationImage(param1:BitmapData) : void
      {
         _SafeStr_10021 = param1;
      }
      
      public function set iconImage(param1:BitmapData) : void
      {
         _SafeStr_7264 = param1;
      }
      
      public function set buttonAction(param1:String) : void
      {
         _SafeStr_9295 = param1;
      }
      
      public function set buttonCaption(param1:String) : void
      {
         _SafeStr_9847 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_2525 = "_-61b"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_3021 = "_-LP"
 * @identifier _SafeStr_7264 = "_-k17"
 * @identifier _SafeStr_9295 = "_-rg"
 * @identifier _SafeStr_9847 = "_-42B"
 * @identifier _SafeStr_10021 = "_-h1n"
 */
