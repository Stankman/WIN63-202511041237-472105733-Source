package com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.utils._SafeCls_6125;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.session._SafeCls_6113;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   import com.sulake.habbo.window.widgets._SafeCls_6282;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class VariableHolderPreviewer implements _SafeCls_5993, _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_8031:Number;
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_2452:WiredMenuController;
      
      private var _SafeStr_8023:int = 0;
      
      private var _SafeStr_8838:int = -1;
      
      public function VariableHolderPreviewer(param1:_SafeCls_5986, param2:WiredMenuController)
      {
         super();
         _container = param1;
         _SafeStr_2452 = param2;
         clearPreviewer();
      }
      
      public static function centerContainer(param1:_SafeCls_5959) : void
      {
         param1.x = param1.parent.width / 2 - param1.width / 2;
         param1.y = param1.parent.height / 2 - param1.height / 2;
      }
      
      public function clearPreviewer() : void
      {
         _SafeStr_8023 = 0;
         _SafeStr_8838 = -1;
         previewFurniInstructionText.visible = false;
         previewUserInstructionText.visible = false;
         previewAvatarWidget.visible = false;
         previewPetWidget.visible = false;
         previewImageBitmap.visible = false;
         previewGlobalPlaceholder.visible = false;
      }
      
      public function setFurniInstructions() : void
      {
         clearPreviewer();
         previewFurniInstructionText.visible = true;
      }
      
      public function setUserInstructions() : void
      {
         clearPreviewer();
         previewUserInstructionText.visible = true;
      }
      
      public function setPreviewByUserIndex(param1:int) : void
      {
         var _loc4_:_SafeCls_6282 = null;
         var _loc3_:_SafeCls_6167 = null;
         if(param1 == _SafeStr_8838)
         {
            return;
         }
         clearPreviewer();
         var _loc2_:_SafeCls_6113 = _SafeStr_2452.roomEvents.roomSession.userDataManager.getUserDataByIndex(param1);
         if(_loc2_ == null)
         {
            return;
         }
         switch(_loc2_.type - 1)
         {
            case 0:
            case 2:
            case 3:
               previewAvatarWidget.visible = true;
               _loc3_ = previewAvatarWidget.widget as _SafeCls_6167;
               _loc3_.figure = _loc2_.figure;
               centerContainer(previewAvatarWidget);
               break;
            case 1:
               previewPetWidget.visible = true;
               _loc4_ = previewPetWidget.widget as _SafeCls_6282;
               _loc4_.figure = _loc2_.figure;
               centerContainer(previewPetWidget);
         }
         _SafeStr_8838 = param1;
      }
      
      public function setFurniByObjectId(param1:int) : void
      {
         var _loc4_:int = 0;
         if(param1 == _SafeStr_8023 || -param1 == _SafeStr_8023)
         {
            return;
         }
         clearPreviewer();
         if(param1 >= 0)
         {
            _loc4_ = 10;
         }
         else
         {
            param1 = -param1;
            _loc4_ = 20;
         }
         var _loc3_:IRoomEngine = _SafeStr_2452.roomEngine;
         var _loc2_:_SafeCls_6123 = _loc3_.getRoomObjectImage(_loc3_.activeRoomId,param1,_loc4_,new Vector3d(180),64,null);
         if(_loc2_.data != null)
         {
            previewImageBitmap.bitmap = _loc2_.data.clone();
            if(_loc2_.data.width >= _container.width - 6 || _loc2_.data.height > _container.height - 6)
            {
               (previewImageBitmap as _SafeCls_6125).zoomX = 0.5;
               (previewImageBitmap as _SafeCls_6125).zoomY = 0.5;
            }
            else
            {
               (previewImageBitmap as _SafeCls_6125).zoomX = 1;
               (previewImageBitmap as _SafeCls_6125).zoomY = 1;
            }
            previewImageBitmap.visible = true;
            centerContainer(previewImageBitmap);
         }
         _SafeStr_8023 = param1;
      }
      
      public function setGlobalPlaceholder() : void
      {
         clearPreviewer();
         previewGlobalPlaceholder.visible = true;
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
         _SafeStr_8031 = -1;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get previewFurniInstructionText() : ITextWindow
      {
         return _container.findChildByName("preview_instruction_furni") as ITextWindow;
      }
      
      private function get previewUserInstructionText() : ITextWindow
      {
         return _container.findChildByName("preview_instruction_user") as ITextWindow;
      }
      
      private function get previewAvatarWidget() : _SafeCls_6062
      {
         return _container.findChildByName("preview_avatar") as _SafeCls_6062;
      }
      
      private function get previewPetWidget() : _SafeCls_6062
      {
         return _container.findChildByName("preview_pet") as _SafeCls_6062;
      }
      
      private function get previewImageBitmap() : _SafeCls_6139
      {
         return _container.findChildByName("preview_image_bitmap") as _SafeCls_6139;
      }
      
      private function get previewGlobalPlaceholder() : IStaticBitmapWrapperWindow
      {
         return _container.findChildByName("global_placeholder") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6113 = "_-62m"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6125 = "_-O1n"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6282 = "_-r1Z"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_8023 = "_-C1S"
 * @identifier _SafeStr_8031 = "_-Y1k"
 * @identifier _SafeStr_8838 = "_-C1c"
 */
