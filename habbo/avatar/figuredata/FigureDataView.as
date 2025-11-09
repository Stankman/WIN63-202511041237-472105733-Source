package com.sulake.habbo.avatar.figuredata
{
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.window.widgets.IRoomPreviewerWidget;
   
   public class FigureDataView implements _SafeCls_4502
   {
      
      public static const PREVIEW_AVATAR_DIRECTION:int = 4;
      
      private var _SafeStr_6541:IRoomPreviewerWidget;
      
      private var _SafeStr_6732:RoomPreviewer;
      
      private var _SafeStr_6558:FigureData;
      
      private var _figureString:String;
      
      private var _SafeStr_2472:Boolean;
      
      public function FigureDataView(param1:FigureData)
      {
         super();
         _SafeStr_6558 = param1;
         _SafeStr_6541 = param1.avatarEditor.view.getFigureContainer().widget as IRoomPreviewerWidget;
         _SafeStr_6732 = _SafeStr_6541.roomPreviewer;
         _SafeStr_6732.updateRoomWallsAndFloorVisibility(false,false);
      }
      
      public function update(param1:String, param2:int = 0, param3:int = 4) : void
      {
         _figureString = param1;
         if(_SafeStr_6732.isRoomEngineReady)
         {
            _SafeStr_6732.addAvatarIntoRoom(param1,param2);
            _SafeStr_6732.updateAvatarDirection(param3,param3);
            _SafeStr_6732.updatePreviewRoomView(true);
            _SafeStr_6732.updateRoomEngine();
         }
         else
         {
            var _loc4_:_SafeCls_5991 = _SafeStr_6558.avatarEditor.manager.avatarRenderManager.createAvatarImage(param1,"h",null,this);
            _SafeStr_6541.showPreview(null.getCroppedImage("full"));
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(param1 == _figureString)
         {
            var _loc2_:_SafeCls_5991 = _SafeStr_6558.avatarEditor.manager.avatarRenderManager.createAvatarImage(param1,"h",null,this);
            _SafeStr_6541.showPreview(null.getCroppedImage("full"));
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_6732 = "_-71l"
 */
