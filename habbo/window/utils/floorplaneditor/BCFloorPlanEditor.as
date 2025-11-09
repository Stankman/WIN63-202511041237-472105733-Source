package com.sulake.habbo.window.utils.floorplaneditor
{
   import _SafePkg_1418._SafeCls_1926;
   import _SafePkg_168._SafeCls_241;
   import _SafePkg_368._SafeCls_1023;
   import _SafePkg_731._SafeCls_1134;
   import _SafePkg_731._SafeCls_730;
   import _SafePkg_731._SafeCls_1016;
   import _SafePkg_1436._SafeCls_1590;
   import _SafePkg_1351._SafeCls_1880;
   import _SafePkg_199._SafeCls_968;
   import _SafePkg_199._SafeCls_1165;
   import _SafePkg_327._SafeCls_326;
   import _SafePkg_327._SafeCls_1174;
   import _SafePkg_1754._SafeCls_1753;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IScrollbarWindow;
   import com.sulake.core.window.components.InteractiveController;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   import flash.display.BitmapData;
   import flash.events.KeyboardEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   
   public class BCFloorPlanEditor implements _SafeCls_75
   {
      
      private static const PREVIEW_UPDATE_MS:uint = 2000;
      
      private static const WALL_HEIGHT_LIMIT:int = 16;
      
      public static var floor_plan_editor_layout:Class = floor_plan_editor_bc_xml$062c717775d2a3b3243c0af41d3309951861357089;
      
      public static var floor_plan_editor_export_import:Class = floor_plan_export_import_xml$1874800ec017f0c7a5e3579d1963b3b41492987884;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _floorHeightMapMessageEvent:_SafeCls_968;
      
      private var _entryTileDataMessageEvent:_SafeCls_1174;
      
      private var _occupiedTilesMessageEvent:_SafeCls_326;
      
      private var _roomVisualizationSettingsMessageEvent:_SafeCls_1165;
      
      private var _buildersClubSubscriptionStatusMessageEvent:_SafeCls_241;
      
      private var _perkAllowancesMessageEvent:_SafeCls_1023;
      
      private var _floorPlanCache:FloorPlanCache;
      
      private var _floorPlanPreviewer:FloorPlanPreviewer;
      
      private var _heightMapEditor:HeightMapEditor;
      
      private var _importExportDialog:ImportExportDialog;
      
      private var _lastReceivedMapEvent:_SafeCls_968;
      
      private var _editorWindow:_SafeCls_6138;
      
      private var _drawModes:Array = ["add_tile","remove_tile","increase_height","decrease_height","set_enter_tile"];
      
      private var _drawMode:String = _drawModes[0];
      
      private var _floorThickness:int;
      
      private var _wallThickness:int;
      
      private var _msSinceLastPreviewUpdate:uint;
      
      private var _bcSecondsLeft:int = 0;
      
      private var _bcSecondsCountdownTimer:Timer;
      
      private var _largeFloorPlansAllowed:Boolean = false;
      
      private var _fixedWallsHeight:int;
      
      private var _colorMapMouseDown:Boolean = false;
      
      private var _wallHeightSliderMouseDown:Boolean = false;
      
      public function BCFloorPlanEditor(param1:HabboWindowManagerComponent)
      {
         super();
         _floorPlanCache = new FloorPlanCache(this);
         _windowManager = param1;
         if(_windowManager.communication != null)
         {
            _floorHeightMapMessageEvent = new _SafeCls_968(onFloorHeightMap);
            _entryTileDataMessageEvent = new _SafeCls_1174(onEntryTileData);
            _occupiedTilesMessageEvent = new _SafeCls_326(onOccupiedTiles);
            _roomVisualizationSettingsMessageEvent = new _SafeCls_1165(onRoomVisualizationSettings);
            _buildersClubSubscriptionStatusMessageEvent = new _SafeCls_241(onBcStatus);
            _perkAllowancesMessageEvent = new _SafeCls_1023(onPerkAllowances);
            _windowManager.communication.addHabboConnectionMessageEvent(_floorHeightMapMessageEvent);
            _windowManager.communication.addHabboConnectionMessageEvent(_buildersClubSubscriptionStatusMessageEvent);
            _windowManager.communication.addHabboConnectionMessageEvent(_entryTileDataMessageEvent);
            _windowManager.communication.addHabboConnectionMessageEvent(_occupiedTilesMessageEvent);
            _windowManager.communication.addHabboConnectionMessageEvent(_roomVisualizationSettingsMessageEvent);
            _windowManager.communication.addHabboConnectionMessageEvent(_perkAllowancesMessageEvent);
         }
         if(param1.roomEngine)
         {
            param1.roomEngine.events.addEventListener("REE_DISPOSED",onRoomDisposed);
         }
         param1.registerUpdateReceiver(this,0);
      }
      
      public static function getThicknessSettingBySelectionIndex(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return -2;
            case 1:
               return -1;
            case 3:
               return 1;
            default:
               return 0;
         }
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_floorHeightMapMessageEvent != null)
         {
            _windowManager.communication.removeHabboConnectionMessageEvent(_floorHeightMapMessageEvent);
            _windowManager.communication.removeHabboConnectionMessageEvent(_entryTileDataMessageEvent);
            _windowManager.communication.removeHabboConnectionMessageEvent(_occupiedTilesMessageEvent);
            _windowManager.communication.removeHabboConnectionMessageEvent(_roomVisualizationSettingsMessageEvent);
            _windowManager.communication.removeHabboConnectionMessageEvent(_buildersClubSubscriptionStatusMessageEvent);
            _windowManager.communication.removeHabboConnectionMessageEvent(_perkAllowancesMessageEvent);
            _floorHeightMapMessageEvent = null;
            _entryTileDataMessageEvent = null;
            _occupiedTilesMessageEvent = null;
            _roomVisualizationSettingsMessageEvent = null;
         }
         if(windowManager.roomEngine && !windowManager.roomEngine.disposed)
         {
            windowManager.roomEngine.events.removeEventListener("REE_DISPOSED",onRoomDisposed);
         }
         _windowManager.removeUpdateReceiver(this);
         _windowManager = null;
      }
      
      public function get disposed() : Boolean
      {
         return _windowManager == null;
      }
      
      private function onBcStatus(param1:_SafeCls_241) : void
      {
         var _loc2_:_SafeCls_1880 = param1.getParser();
         _bcSecondsLeft = _loc2_.secondsLeft;
         if(!_bcSecondsCountdownTimer)
         {
            _bcSecondsCountdownTimer = new Timer(10000);
            _bcSecondsCountdownTimer.addEventListener("timer",onBcCountdownTimerEvent);
            _bcSecondsCountdownTimer.start();
         }
      }
      
      private function onBcCountdownTimerEvent(param1:TimerEvent) : void
      {
         _bcSecondsLeft -= 10;
         if(_editorWindow && _editorWindow.visible)
         {
            if(_bcSecondsLeft > 0 || _windowManager.sessionDataManager.hasSecurity(4))
            {
               _editorWindow.findChildByName("save").enable();
            }
            else
            {
               _editorWindow.findChildByName("save").disable();
            }
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_editorWindow == null || Boolean(_editorWindow.disposed))
         {
            if(!param1)
            {
               return;
            }
            createEditorWindow();
         }
         _editorWindow.visible = param1;
         if(param1)
         {
            _windowManager.communication.connection.send(new _SafeCls_730());
            _windowManager.communication.connection.send(new _SafeCls_1016());
            updateThicknessSelection();
            centerScrollableViews();
            updateWallHeight(_fixedWallsHeight);
         }
         else
         {
            _heightMapEditor.colorPickMode = false;
         }
      }
      
      public function get visible() : Boolean
      {
         return _editorWindow != null && Boolean(_editorWindow.visible);
      }
      
      private function createEditorWindow() : void
      {
         var _loc1_:ByteArray = new floor_plan_editor_layout() as ByteArray;
         var _loc2_:XML = new XML(_loc1_.readUTFBytes(_loc1_.length));
         _editorWindow = _windowManager.buildFromXML(_loc2_,1) as _SafeCls_6138;
         _editorWindow.procedure = editorWindowProcedure;
         _editorWindow.findChildByName("tile_height_colormap").procedure = colorMapWindowProcedure;
         _editorWindow.findChildByName("wall_height_slider").procedure = wallHeightSliderProcedure;
         _editorWindow.center();
         _floorPlanPreviewer = new FloorPlanPreviewer(this);
         _heightMapEditor = new HeightMapEditor(this);
         _loc1_ = new floor_plan_editor_export_import() as ByteArray;
         _importExportDialog = new ImportExportDialog(this,new XML(_loc1_.readUTFBytes(_loc1_.length)));
         _floorPlanPreviewer.updatePreview();
         _heightMapEditor.refreshFromCache();
         createTileHeightColorMap(_heightMapEditor.heigthColorMap);
         setDrawMode("add_tile");
         IItemListWindow(_editorWindow.findChildByName("heightmap_wrapper")).disableAutodrag = true;
         IItemListWindow(_editorWindow.findChildByName("preview_wrapper")).disableAutodrag = true;
         if(!_windowManager.sessionDataManager.hasSecurity(4) && _bcSecondsLeft <= 0)
         {
            _editorWindow.findChildByName("save").disable();
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_drawMode != "" && _editorWindow)
         {
            for each(var _loc2_ in _drawModes)
            {
               if(_drawMode == _loc2_)
               {
                  InteractiveController(_editorWindow.findChildByName(_loc2_)).state = InteractiveController(_editorWindow.findChildByName(_loc2_)).state | 0x10;
               }
               else
               {
                  InteractiveController(_editorWindow.findChildByName(_loc2_)).state = InteractiveController(_editorWindow.findChildByName(_loc2_)).state & ~0x10;
               }
            }
         }
         _msSinceLastPreviewUpdate += param1;
         if(_msSinceLastPreviewUpdate > 2000 && _floorPlanPreviewer)
         {
            _floorPlanPreviewer.updatePreview();
            _msSinceLastPreviewUpdate = 0;
         }
      }
      
      private function get isWallHeightSettingSelected() : Boolean
      {
         return _SafeCls_6016(_editorWindow.findChildByName("walls_fixed_height_enabled_checkbox")).isSelected;
      }
      
      private function editorWindowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "header_button_close":
               case "cancel":
                  visible = false;
                  break;
               case "refresh":
                  _floorPlanPreviewer.updatePreview();
                  break;
               case "save":
                  _floorThickness = _SafeCls_6144(_editorWindow.findChildByName("floor_thickness_drop")).selection;
                  _wallThickness = _SafeCls_6144(_editorWindow.findChildByName("wall_thickness_drop")).selection;
                  _windowManager.communication.connection.send(new _SafeCls_1134(_floorPlanCache.getData(),_floorPlanCache.entryPoint.x,_floorPlanCache.entryPoint.y,_floorPlanCache.entryPointDir,getThicknessSettingBySelectionIndex(_wallThickness),getThicknessSettingBySelectionIndex(_floorThickness),isWallHeightSettingSelected ? _fixedWallsHeight : -1));
                  break;
               case "reload":
                  _floorPlanCache.onFloorHeightMap(_lastReceivedMapEvent);
                  if(_floorPlanPreviewer)
                  {
                     _floorPlanPreviewer.updatePreview();
                  }
                  if(_heightMapEditor)
                  {
                     _heightMapEditor.refreshFromCache();
                  }
                  _windowManager.communication.connection.send(new _SafeCls_1016());
                  _windowManager.communication.connection.send(new _SafeCls_730());
                  break;
               case "import_export":
                  _importExportDialog.visible = !_importExportDialog.visible;
                  break;
               case "enterdirection_left":
                  _floorPlanCache.entryPointDir++;
                  updateEntryDirectionAvatar();
                  break;
               case "enterdirection_right":
                  _floorPlanCache.entryPointDir--;
                  updateEntryDirectionAvatar();
                  break;
               case "zoom":
                  if(_heightMapEditor.zoomLevel == 1)
                  {
                     _heightMapEditor.zoomLevel = 2;
                  }
                  else
                  {
                     _heightMapEditor.zoomLevel = 1;
                  }
                  _heightMapEditor.refreshFromCache();
                  break;
               case "walls_fixed_height_enabled_checkbox":
                  enableWallHeightControls(isWallHeightSettingSelected);
                  if(isWallHeightSettingSelected && _fixedWallsHeight == -1)
                  {
                     _fixedWallsHeight = parseInt(_editorWindow.findChildByName("wall_height_number").caption) - 1;
                  }
            }
            if(_drawModes.indexOf(param2.name) != -1)
            {
               setDrawMode(param2.name);
            }
         }
      }
      
      public function onKeyboardEvent(param1:KeyboardEvent) : void
      {
         if(param1.type == "keyDown")
         {
            switch(param1.keyCode)
            {
               case 107:
                  _heightMapEditor.drawingHeight++;
                  break;
               case 109:
                  _heightMapEditor.drawingHeight++;
                  break;
               case 16:
                  if(_heightMapEditor)
                  {
                     _heightMapEditor.colorPickMode = true;
                  }
            }
         }
         else if(param1.type == "keyUp")
         {
            if(param1.keyCode == 16)
            {
               if(_heightMapEditor)
               {
                  _heightMapEditor.colorPickMode = false;
               }
            }
         }
      }
      
      private function setDrawMode(param1:String) : void
      {
         _drawMode = param1;
      }
      
      private function colorMapWindowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:WindowMouseEvent = null;
         var _loc4_:* = 0;
         if(param1.type == "WME_DOWN")
         {
            _colorMapMouseDown = true;
         }
         else if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
         {
            _colorMapMouseDown = false;
         }
         else if(param1.type == "WME_CLICK" || _colorMapMouseDown && param1.type == "WME_MOVE")
         {
            _loc3_ = param1 as WindowMouseEvent;
            _loc4_ = _loc3_.localX / _editorWindow.findChildByName("tile_height_colormap").width * _heightMapEditor.heigthColorMap.length;
            updateColorSliderTrack(_loc4_);
            _heightMapEditor.drawingHeight = _loc4_;
         }
      }
      
      public function updateColorSliderTrack(param1:uint) : void
      {
         _editorWindow.findChildByName("tile_height_slider_track").x = param1 * (Number(_editorWindow.findChildByName("tile_height_colormap").width) / _heightMapEditor.heigthColorMap.length);
      }
      
      private function wallHeightSliderProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:WindowMouseEvent = null;
         var _loc4_:* = 0;
         if(param1.type == "WME_DOWN")
         {
            _wallHeightSliderMouseDown = true;
         }
         else if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
         {
            _wallHeightSliderMouseDown = false;
         }
         else if(param1.type == "WME_CLICK" || _wallHeightSliderMouseDown && param1.type == "WME_MOVE")
         {
            _loc3_ = param1 as WindowMouseEvent;
            _loc4_ = _loc3_.localX / _editorWindow.findChildByName("wall_height_slider").width * 16;
            updateWallHeight(_loc4_);
            _fixedWallsHeight = _loc4_;
         }
         param1.stopPropagation();
      }
      
      public function updateWallHeight(param1:int) : void
      {
         if(param1 == -1)
         {
            _SafeCls_6016(_editorWindow.findChildByName("walls_fixed_height_enabled_checkbox")).unselect();
            enableWallHeightControls(false);
         }
         else
         {
            _SafeCls_6016(_editorWindow.findChildByName("walls_fixed_height_enabled_checkbox")).select();
            enableWallHeightControls(true);
            _editorWindow.findChildByName("wall_height_number").caption = (param1 + 1).toString();
            _editorWindow.findChildByName("wall_height_slider_track").x = param1 * (Number(_editorWindow.findChildByName("wall_height_slider").width) / 16);
         }
      }
      
      private function enableWallHeightControls(param1:Boolean) : void
      {
         if(param1)
         {
            _editorWindow.findChildByName("wall_height_text").enable();
            _editorWindow.findChildByName("wall_height_number").enable();
            _editorWindow.findChildByName("wall_height_slider").enable();
            _editorWindow.findChildByName("wall_height_slider_track").enable();
            _editorWindow.findChildByName("wall_height_text").blend = 1;
            _editorWindow.findChildByName("wall_height_number").blend = 1;
            _editorWindow.findChildByName("wall_height_slider").blend = 1;
            _editorWindow.findChildByName("wall_height_slider_track").blend = 1;
         }
         else
         {
            _editorWindow.findChildByName("wall_height_text").disable();
            _editorWindow.findChildByName("wall_height_number").disable();
            _editorWindow.findChildByName("wall_height_slider").disable();
            _editorWindow.findChildByName("wall_height_slider_track").disable();
            _editorWindow.findChildByName("wall_height_text").blend = 0.6;
            _editorWindow.findChildByName("wall_height_number").blend = 0.6;
            _editorWindow.findChildByName("wall_height_slider").blend = 0.6;
            _editorWindow.findChildByName("wall_height_slider_track").blend = 0.6;
         }
      }
      
      private function onFloorHeightMap(param1:_SafeCls_968) : void
      {
         _lastReceivedMapEvent = param1;
         _floorPlanCache.onFloorHeightMap(param1);
         _fixedWallsHeight = param1.getParser().fixedWallsHeight;
         if(_floorPlanPreviewer)
         {
            _floorPlanPreviewer.updatePreview();
         }
         if(_heightMapEditor)
         {
            _heightMapEditor.refreshFromCache();
         }
         if(_editorWindow)
         {
            updateWallHeight(_fixedWallsHeight);
         }
      }
      
      private function onEntryTileData(param1:_SafeCls_1174) : void
      {
         if(!_editorWindow)
         {
            return;
         }
         var _loc2_:_SafeCls_1926 = param1.getParser();
         _floorPlanCache.entryPoint = new Point(_loc2_.x,_loc2_.y);
         _floorPlanCache.entryPointDir = _loc2_.dir;
         if(_heightMapEditor)
         {
            _heightMapEditor.refreshFromCache();
         }
         updateEntryDirectionAvatar();
      }
      
      private function onOccupiedTiles(param1:_SafeCls_326) : void
      {
         _floorPlanCache.onOccupiedTiles(param1);
         if(_heightMapEditor)
         {
            _heightMapEditor.refreshFromCache();
         }
      }
      
      private function onRoomVisualizationSettings(param1:_SafeCls_1165) : void
      {
         var _loc2_:_SafeCls_1590 = param1.getParser();
         _floorThickness = getThicknessSelectionIndex(_loc2_.floorThicknessMultiplier);
         _wallThickness = getThicknessSelectionIndex(_loc2_.wallThicknessMultiplier);
         updateThicknessSelection();
      }
      
      private function onPerkAllowances(param1:_SafeCls_1023) : void
      {
         var _loc2_:_SafeCls_1753 = param1.getParser();
         _largeFloorPlansAllowed = _loc2_.isPerkAllowed("BUILDER_AT_WORK");
      }
      
      public function updatePreviewBitmap(param1:BitmapData) : void
      {
         var _loc2_:_SafeCls_6139 = _SafeCls_6139(_editorWindow.findChildByName("preview_bitmap"));
         _loc2_.bitmap = param1;
      }
      
      private function createTileHeightColorMap(param1:Vector.<Array>) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:* = 0;
         var _loc6_:_SafeCls_6139 = _editorWindow.findChildByName("tile_height_colormap") as _SafeCls_6139;
         _loc6_.bitmap = new BitmapData(_loc6_.width,_loc6_.height,false,0);
         var _loc3_:Rectangle = new Rectangle(0,0,1,_loc6_.height);
         _loc4_ = 0;
         while(_loc4_ < _loc6_.width)
         {
            _loc5_ = _loc4_ / _loc6_.width * param1.length;
            _loc2_ = uint((uint(255 * param1[_loc5_][0]) << 16) + (uint(255 * param1[_loc5_][1]) << 8) + uint(255 * param1[_loc5_][2]));
            _loc3_.x = _loc4_;
            _loc6_.bitmap.fillRect(_loc3_,_loc2_);
            _loc4_++;
         }
      }
      
      private function updateEntryDirectionAvatar() : void
      {
         var _loc1_:_SafeCls_6167 = _SafeCls_6062(_editorWindow.findChildByName("enterdirection_ghost_avatar")).widget as _SafeCls_6167;
         _loc1_.direction = _floorPlanCache.entryPointDir;
      }
      
      private function getThicknessSelectionIndex(param1:Number) : int
      {
         switch(param1)
         {
            case 0.25:
               return 0;
            case 0.5:
               return 1;
            case 2:
               return 3;
            default:
               return 2;
         }
      }
      
      private function updateThicknessSelection() : void
      {
         if(_editorWindow)
         {
            _SafeCls_6144(_editorWindow.findChildByName("wall_thickness_drop")).selection = _wallThickness;
            _SafeCls_6144(_editorWindow.findChildByName("floor_thickness_drop")).selection = _floorThickness;
         }
      }
      
      private function centerScrollableViews() : void
      {
         var _loc1_:IScrollbarWindow = _editorWindow.findChildByName("heightmap_scroll_horizontal") as IScrollbarWindow;
         var _loc2_:IScrollbarWindow = _editorWindow.findChildByName("heightmap_scroll_vertical") as IScrollbarWindow;
         var _loc4_:IScrollbarWindow = _editorWindow.findChildByName("preview_scroll_horizontal") as IScrollbarWindow;
         var _loc3_:IScrollbarWindow = _editorWindow.findChildByName("preview_scroll_vertical") as IScrollbarWindow;
         _loc1_.scrollH = 0.5;
         _loc2_.scrollV = 0.5;
         _loc4_.scrollH = 0.5;
         _loc3_.scrollV = 0.5;
      }
      
      private function onRoomDisposed(param1:RoomEngineEvent) : void
      {
         visible = false;
      }
      
      public function get windowManager() : HabboWindowManagerComponent
      {
         return _windowManager;
      }
      
      public function get heightMapBitmapElement() : _SafeCls_6139
      {
         return _editorWindow.findChildByName("heightmap_bitmap") as _SafeCls_6139;
      }
      
      public function get floorPlanCache() : FloorPlanCache
      {
         return _floorPlanCache;
      }
      
      public function get drawModes() : Array
      {
         return _drawModes;
      }
      
      public function get drawMode() : String
      {
         return _drawMode;
      }
      
      public function get heightMapEditor() : HeightMapEditor
      {
         return _heightMapEditor;
      }
      
      public function get largeFloorPlansAllowed() : Boolean
      {
         return _largeFloorPlansAllowed;
      }
      
      public function get lastReceivedFloorPlan() : String
      {
         if(_lastReceivedMapEvent)
         {
            return _lastReceivedMapEvent.getParser().text;
         }
         return "";
      }
      
      public function get floorThickness() : int
      {
         return _floorThickness;
      }
      
      public function get wallThickness() : int
      {
         return _wallThickness;
      }
      
      public function get bcSecondsLeft() : int
      {
         return _bcSecondsLeft;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_241 = "_-kp"
 * @identifier _SafeCls_326 = "_-31g"
 * @identifier _SafeCls_730 = "_-Y1F"
 * @identifier _SafeCls_968 = "_-22f"
 * @identifier _SafeCls_1016 = "_-t1i"
 * @identifier _SafeCls_1023 = "_-4h"
 * @identifier _SafeCls_1134 = "_-W1q"
 * @identifier _SafeCls_1165 = "_-yC"
 * @identifier _SafeCls_1174 = "_-Oo"
 * @identifier _SafeCls_1590 = "_-G1p"
 * @identifier _SafeCls_1753 = "_-U1F"
 * @identifier _SafeCls_1880 = "_-G1P"
 * @identifier _SafeCls_1926 = "_-L2k"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_327 = "_-o14"
 * @identifier _SafePkg_368 = "_-6r"
 * @identifier _SafePkg_731 = "_-D10"
 * @identifier _SafePkg_1351 = "_-VT"
 * @identifier _SafePkg_1418 = "_-1C"
 * @identifier _SafePkg_1436 = "_-D2E"
 * @identifier _SafePkg_1754 = "_-xd"
 */
