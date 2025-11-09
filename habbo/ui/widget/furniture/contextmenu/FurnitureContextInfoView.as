package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import com.sulake.habbo.ui.widget.contextmenu.ButtonMenuView;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_6004;
   import com.sulake.room.object.IRoomObject;
   
   public class FurnitureContextInfoView extends ButtonMenuView
   {
      
      protected var _SafeStr_6981:IRoomObject;
      
      protected var _SafeStr_2752:String;
      
      public function FurnitureContextInfoView(param1:_SafeCls_6004)
      {
         super(param1);
      }
      
      public static function setup(param1:FurnitureContextInfoView, param2:IRoomObject, param3:String = "") : void
      {
         param1._SafeStr_6981 = param2;
         param1._SafeStr_2752 = param3;
         setupContext(param1);
      }
      
      protected function get roomObject() : IRoomObject
      {
         return _SafeStr_6981;
      }
      
      override public function dispose() : void
      {
         _SafeStr_6981 = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6004 = "_-xS"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_6981 = "_-92S"
 */
