package com.sulake.habbo.roomevents.wired_menu.variables_management.detail
{
   import _SafePkg_166._SafeCls_450;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   import com.sulake.habbo.window.widgets._SafeCls_6282;
   import flash.display.BitmapData;
   
   public class PermanentVariableHolderPreviewer implements _SafeCls_5993, _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_2452:WiredMenuController;
      
      private var _SafeStr_2533:int;
      
      public function PermanentVariableHolderPreviewer(param1:_SafeCls_5986, param2:WiredMenuController)
      {
         super();
         _container = param1;
         _SafeStr_2452 = param2;
         clearPreviewer();
         previewAvatarRegion.addEventListener("WME_CLICK",onPreviewAvatarClicked);
      }
      
      public static function centerContainer(param1:_SafeCls_5959) : void
      {
         param1.x = param1.parent.width / 2 - param1.width / 2;
         param1.y = param1.parent.height / 2 - param1.height / 2;
      }
      
      private function onPreviewAvatarClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_2452.send(new _SafeCls_450(_SafeStr_2533,true));
      }
      
      public function clearPreviewer() : void
      {
         previewAvatarWidget.visible = false;
         previewPetWidget.visible = false;
      }
      
      public function setPetPreview(param1:String) : void
      {
         clearPreviewer();
         previewPetWidget.visible = true;
         var _loc2_:_SafeCls_6282 = previewPetWidget.widget as _SafeCls_6282;
         _loc2_.figure = param1;
         centerContainer(previewPetWidget);
      }
      
      public function setUserPreview(param1:String, param2:int = -1) : void
      {
         clearPreviewer();
         previewAvatarWidget.visible = true;
         var _loc3_:_SafeCls_6167 = previewAvatarWidget.widget as _SafeCls_6167;
         _loc3_.figure = param1;
         centerContainer(previewAvatarWidget);
         _SafeStr_2533 = param2;
         previewAvatarRegion.visible = param2 != -1;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_2533 = -1;
         _container = null;
         _SafeStr_2452 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get previewAvatarWidget() : _SafeCls_6062
      {
         return _container.findChildByName("avatar_preview") as _SafeCls_6062;
      }
      
      private function get previewAvatarRegion() : IRegionWindow
      {
         return _container.findChildByName("avatar_preview_region") as IRegionWindow;
      }
      
      private function get previewPetWidget() : _SafeCls_6062
      {
         return _container.findChildByName("pet_preview") as _SafeCls_6062;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6282 = "_-r1Z"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2533 = "_-g1E"
 */
