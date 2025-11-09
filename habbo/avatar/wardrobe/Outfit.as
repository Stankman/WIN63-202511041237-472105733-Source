package com.sulake.habbo.avatar.wardrobe
{
   import com.sulake.habbo.avatar.HabboAvatarEditor;
   import com.sulake.habbo.avatar.IOutfit;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import flash.display.BitmapData;
   
   public class Outfit implements IOutfit, _SafeCls_4502
   {
      
      private var _SafeStr_2452:HabboAvatarEditor;
      
      private var _SafeStr_2519:String;
      
      private var _SafeStr_2253:String;
      
      private var _SafeStr_6543:OutfitView;
      
      private var _SafeStr_2472:Boolean;
      
      public function Outfit(param1:HabboAvatarEditor, param2:String, param3:String)
      {
         super();
         _SafeStr_2452 = param1;
         _SafeStr_6543 = new OutfitView(param1.manager.windowManager,param1.manager.assets,param2 != "");
         switch(param3)
         {
            case "M":
            case "m":
            case "M":
               param3 = "M";
               break;
            case "F":
            case "f":
            case "F":
               param3 = "F";
         }
         _SafeStr_2519 = param2;
         _SafeStr_2253 = param3;
         update();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         _SafeStr_2519 = null;
         _SafeStr_2253 = null;
         _SafeStr_2472 = true;
         _SafeStr_2452 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function update() : void
      {
         var _loc1_:BitmapData = null;
         var _loc3_:Boolean = _SafeStr_2452.manager.getBoolean("zoom.enabled");
         var _loc2_:_SafeCls_5991 = _SafeStr_2452.manager.avatarRenderManager.createAvatarImage(figure,_loc3_ ? "h" : "sh",_SafeStr_2253,this);
         if(_loc2_)
         {
            _loc2_.setDirection("full",4);
            _loc1_ = _loc2_.getImage("full",true,_loc3_ ? 0.5 : 1);
            if(_SafeStr_6543 && _loc1_)
            {
               _SafeStr_6543.update(_loc1_);
            }
            _loc2_.dispose();
         }
      }
      
      public function get figure() : String
      {
         return _SafeStr_2519;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get view() : OutfitView
      {
         return _SafeStr_6543;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         update();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2519 = "_-81N"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
