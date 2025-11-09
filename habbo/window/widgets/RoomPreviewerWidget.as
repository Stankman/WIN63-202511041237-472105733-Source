package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6051;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   
   public class RoomPreviewerWidget implements IRoomPreviewerWidget
   {
      
      public static const TYPE:String = "room_previewer";
      
      private static const SCALE_KEY:String = "room_previewer:scale";
      
      private static const _SafeStr_10520:String = "room_previewer:offsetx";
      
      private static const _SafeStr_10560:String = "room_previewer:offsety";
      
      private static const _SafeStr_10917:String = "room_previewer:zoom";
      
      private static var ROOM_ID_COUNTER:int = 2;
      
      private static const SCALE_DEFAULT:PropertyStruct = new PropertyStruct("room_previewer:scale",64,"int",false,[32,64]);
      
      private static const OFFSET_X_DEFAULT:PropertyStruct = new PropertyStruct("room_previewer:offsetx",0,"int",false);
      
      private static const OFFSET_Y_DEFAULT:PropertyStruct = new PropertyStruct("room_previewer:offsety",0,"int",false);
      
      private static const ZOOM_DEFAULT:PropertyStruct = new PropertyStruct("room_previewer:zoom",1,"int",false);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _SafeStr_7025:_SafeCls_6051;
      
      private var _SafeStr_6732:RoomPreviewer;
      
      private var _SafeStr_3537:int = int(SCALE_DEFAULT.value);
      
      private var _offsetX:int = 0;
      
      private var _offsetY:int = 0;
      
      private var _SafeStr_8628:int = int(ZOOM_DEFAULT.value);
      
      public function RoomPreviewerWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         if(param2.roomEngine)
         {
            param2.roomEngine.events.addEventListener("REE_INITIALIZED",onRoomInitialized);
         }
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("room_previewer_xml").content as XML) as _SafeCls_5986;
         _SafeStr_7025 = _SafeStr_2622.findChildByName("room_canvas") as _SafeCls_6051;
         _SafeStr_6732 = new RoomPreviewer(param2.roomEngine,ROOM_ID_COUNTER++);
         _SafeStr_6732.createRoomForPreviews();
         _SafeStr_2622.addEventListener("WME_CLICK",onClickRoomView);
         _SafeStr_2622.addEventListener("WE_RESIZE",onResizeCanvas);
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
         _SafeStr_6732.modifyRoomCanvas(_SafeStr_2622.width,_SafeStr_2622.height);
      }
      
      public function get scale() : int
      {
         return _SafeStr_3537;
      }
      
      public function set scale(param1:int) : void
      {
         _SafeStr_3537 = param1;
         refresh();
      }
      
      public function get offsetX() : int
      {
         return _offsetX;
      }
      
      public function set offsetX(param1:int) : void
      {
         _offsetX = param1;
         refresh();
      }
      
      public function get offsetY() : int
      {
         return _offsetY;
      }
      
      public function set offsetY(param1:int) : void
      {
         _offsetY = param1;
         refresh();
      }
      
      public function get zoom() : int
      {
         return _SafeStr_8628;
      }
      
      public function set zoom(param1:int) : void
      {
         _SafeStr_8628 = param1;
         refresh();
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(SCALE_DEFAULT.withValue(_SafeStr_3537));
         _loc1_.push(OFFSET_X_DEFAULT.withValue(_offsetX));
         _loc1_.push(OFFSET_Y_DEFAULT.withValue(_offsetY));
         _loc1_.push(ZOOM_DEFAULT.withValue(_SafeStr_8628));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "room_previewer:scale":
                  scale = int(_loc2_.value);
                  break;
               case "room_previewer:offsetx":
                  offsetX = int(_loc2_.value);
                  break;
               case "room_previewer:offsety":
                  offsetY = int(_loc2_.value);
                  break;
               case "room_previewer:zoom":
                  zoom = int(_loc2_.value);
            }
         }
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6732 != null)
            {
               _SafeStr_6732.dispose();
               _SafeStr_6732 = null;
            }
            if(_SafeStr_2622 != null)
            {
               _SafeStr_2622.dispose();
               _SafeStr_2622 = null;
            }
            if(_SafeStr_6691 != null)
            {
               _SafeStr_6691.rootWindow = null;
               _SafeStr_6691 = null;
            }
            if(_windowManager && _windowManager.roomEngine && _windowManager.roomEngine.events)
            {
               _windowManager.roomEngine.events.removeEventListener("REE_INITIALIZED",onRoomInitialized);
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      private function onRoomInitialized(param1:RoomEngineEvent) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:* = param1.type;
         if("REE_INITIALIZED" === _loc3_)
         {
            if(_SafeStr_6732 && param1.roomId == _SafeStr_6732.previewRoomId)
            {
               _SafeStr_6732.reset(false);
               _loc2_ = _SafeStr_6732.getRoomCanvas(_SafeStr_7025.width,_SafeStr_7025.height);
               if(_loc2_ != null)
               {
                  _SafeStr_7025.setDisplayObject(_loc2_);
               }
            }
         }
      }
      
      private function refresh() : void
      {
         var _loc1_:DisplayObject = null;
         if(_SafeStr_6732 && _SafeStr_6732.isRoomEngineReady)
         {
            _SafeStr_3537 == 64 ? _SafeStr_6732.zoomIn() : _SafeStr_6732.zoomOut();
            _SafeStr_6732.addViewOffset = new Point(_offsetX,_offsetY);
            _loc1_ = _SafeStr_7025.getDisplayObject();
            _loc1_.scaleX = _loc1_.scaleY = zoom;
            _loc1_.x = offsetX;
            _loc1_.y = offsetY;
         }
      }
      
      public function toString() : String
      {
         return "RoomPreviewerWidget";
      }
      
      private function onResizeCanvas(param1:_SafeCls_5966, param2:_SafeCls_5959 = null) : void
      {
         var _loc3_:int = param1.window.width;
         var _loc4_:int = param1.window.height;
         _SafeStr_6732.modifyRoomCanvas(_loc3_,_loc4_);
      }
      
      private function onClickRoomView(param1:WindowMouseEvent) : void
      {
         _SafeStr_6732.changeRoomObjectState();
      }
      
      public function get roomPreviewer() : RoomPreviewer
      {
         return _SafeStr_6732;
      }
      
      public function showPreview(param1:BitmapData) : void
      {
         var _loc2_:Bitmap = new Bitmap(param1);
         _loc2_.scaleX = 2;
         _loc2_.scaleY = 2;
         _SafeStr_7025.setDisplayObject(_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6051 = "_-dD"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_3537 = "_-K1q"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_6732 = "_-71l"
 * @identifier _SafeStr_7025 = "_-FU"
 * @identifier _SafeStr_8628 = "_-H1F"
 * @identifier _SafeStr_10520 = "_-F1A"
 * @identifier _SafeStr_10560 = "_-xF"
 * @identifier _SafeStr_10917 = "_-G2f"
 */
