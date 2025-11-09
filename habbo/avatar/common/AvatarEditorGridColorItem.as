package com.sulake.habbo.avatar.common
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar.structure.figure.IPartColor;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class AvatarEditorGridColorItem
   {
      
      private static const SELECTED_ASSET:String = "avatar_editor_editor_clr_13x21_3";
      
      private static const UNSELECTED_ASSET:String = "avatar_editor_editor_clr_13x21_1";
      
      private static const COLORIZATION_ASSET:String = "avatar_editor_editor_clr_13x21_2";
      
      private var _SafeStr_6558:_SafeCls_6181;
      
      private var _window:_SafeCls_5986;
      
      private var _partColor:IPartColor;
      
      private var _SafeStr_8364:Boolean = false;
      
      private var _SafeStr_6553:IStaticBitmapWrapperWindow;
      
      private var _isDisabledForWearing:Boolean;
      
      public function AvatarEditorGridColorItem(param1:_SafeCls_5986, param2:_SafeCls_6181, param3:IPartColor, param4:Boolean = false)
      {
         super();
         _SafeStr_6558 = param2;
         _window = param1;
         _partColor = param3;
         _isDisabledForWearing = param4;
         _SafeStr_6553 = _window.findChildByTag("BORDER") as IStaticBitmapWrapperWindow;
         setupColor();
         updateThumbData();
         _window.addEventListener("WME_OVER",onMouseOver);
         _window.addEventListener("WME_OUT",onMouseOut);
      }
      
      private function onMouseOut(param1:WindowMouseEvent) : void
      {
         _SafeStr_6553.assetUri = _SafeStr_8364 ? "avatar_editor_editor_clr_13x21_3" : "avatar_editor_editor_clr_13x21_1";
      }
      
      private function onMouseOver(param1:WindowMouseEvent) : void
      {
         _SafeStr_6553.assetUri = "avatar_editor_editor_clr_13x21_3";
      }
      
      private function setupColor() : void
      {
         var _loc1_:BitmapDataAsset = _SafeStr_6558.controller.manager.windowManager.assets.getAssetByName("avatar_editor_editor_clr_13x21_2") as BitmapDataAsset;
         var _loc2_:BitmapData = _loc1_.content as BitmapData;
         var _loc3_:BitmapData = _loc2_.clone();
         var _loc4_:_SafeCls_6139 = _window.findChildByTag("COLOR_IMAGE") as _SafeCls_6139;
         _loc4_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,true,0);
         _loc3_.colorTransform(_loc3_.rect,_partColor.colorTransform);
         _loc4_.bitmap.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
         _loc3_.dispose();
      }
      
      public function dispose() : void
      {
         _SafeStr_6558 = null;
         if(_window != null)
         {
            if(!_window.disposed)
            {
               _window.dispose();
            }
         }
         _window = null;
         _partColor = null;
      }
      
      public function get view() : _SafeCls_5986
      {
         return _window;
      }
      
      public function get isSelected() : Boolean
      {
         return _SafeStr_8364;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         _SafeStr_8364 = param1;
         _SafeStr_6553.assetUri = _SafeStr_8364 ? "avatar_editor_editor_clr_13x21_3" : "avatar_editor_editor_clr_13x21_1";
      }
      
      private function updateThumbData() : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.disposed)
         {
            return;
         }
         _SafeStr_6553.assetUri = "avatar_editor_editor_clr_13x21_3";
         var _loc1_:_SafeCls_5959 = _window.findChildByTag("CLUB_ICON");
         if(_partColor)
         {
            _loc1_.visible = _partColor.clubLevel > 0;
         }
         else
         {
            _loc1_.visible = false;
         }
      }
      
      public function get partColor() : IPartColor
      {
         return _partColor;
      }
      
      public function get isDisabledForWearing() : Boolean
      {
         return _isDisabledForWearing;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeStr_6553 = "_-F2d"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_8364 = "_-K1P"
 */
