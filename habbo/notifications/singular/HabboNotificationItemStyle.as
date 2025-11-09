package com.sulake.habbo.notifications.singular
{
   import com.sulake.core.utils._SafeCls_58;
   import flash.display.BitmapData;
   
   public class HabboNotificationItemStyle
   {
      
      private var _icon:BitmapData;
      
      private var _SafeStr_8696:Boolean;
      
      private var _SafeStr_10089:String;
      
      private var _SafeStr_8805:String;
      
      private var _iconAssetUri:String;
      
      private var _customLayout:String;
      
      private var _SafeStr_9618:String;
      
      private var _SafeStr_3444:Array;
      
      private var _styleName:String;
      
      public function HabboNotificationItemStyle(param1:_SafeCls_58, param2:BitmapData, param3:String, param4:Boolean, param5:String, param6:Array, param7:String)
      {
         super();
         _iconAssetUri = param3;
         if(param1 != null && param3 == null)
         {
            _icon = param1["icon"];
            _SafeStr_8805 = param1["internallink"];
            _customLayout = param1["customlayout"];
            _SafeStr_9618 = param1["customview"];
         }
         if(param2 != null)
         {
            _icon = param2;
            _SafeStr_8696 = param4;
         }
         else
         {
            _SafeStr_8696 = false;
         }
         _SafeStr_10089 = param5;
         _SafeStr_3444 = param6;
         _styleName = param7;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8696 && _icon != null)
         {
            _icon.dispose();
            _icon = null;
         }
      }
      
      public function get icon() : BitmapData
      {
         return _icon;
      }
      
      public function get internalLink() : String
      {
         return _SafeStr_8805;
      }
      
      public function set internalLink(param1:String) : void
      {
         _SafeStr_8805 = param1;
      }
      
      public function get iconSrc() : String
      {
         return _SafeStr_10089;
      }
      
      public function get iconAssetUri() : String
      {
         return _iconAssetUri;
      }
      
      public function get customLayout() : String
      {
         return _customLayout;
      }
      
      public function get customView() : String
      {
         return _SafeStr_9618;
      }
      
      public function get extraData() : Array
      {
         return _SafeStr_3444;
      }
      
      public function get styleName() : String
      {
         return _styleName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_3444 = "_-A20"
 * @identifier _SafeStr_8696 = "_-Qu"
 * @identifier _SafeStr_8805 = "_-ff"
 * @identifier _SafeStr_9618 = "_-21G"
 * @identifier _SafeStr_10089 = "_-s1j"
 */
