package com.sulake.habbo.inventory.bots
{
   import _SafePkg_1726._SafeCls_2050;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar._SafeCls_4301;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BotsView implements IInventoryView, _SafeCls_4502
   {
      
      private const STATE_NULL:int = 0;
      
      private const STATE_INITIALIZING:int = 1;
      
      private const STATE_EMPTY:int = 2;
      
      private const STATE_CONTENT:int = 3;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_6558:BotsModel;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7020:IItemGridWindow;
      
      private var _roomEngine:IRoomEngine;
      
      private var _avatarRenderer:_SafeCls_4301;
      
      private var _gridItems:_SafeCls_58;
      
      private var _SafeStr_6922:BotGridItem;
      
      private var _SafeStr_8156:int = 0;
      
      private var _SafeStr_8845:int;
      
      private var _SafeStr_4000:Boolean = false;
      
      public function BotsView(param1:BotsModel, param2:_SafeCls_4295, param3:_SafeCls_55, param4:IRoomEngine, param5:_SafeCls_4301)
      {
         super();
         _SafeStr_6558 = param1;
         _SafeStr_7240 = param3;
         _windowManager = param2;
         _roomEngine = param4;
         _avatarRenderer = param5;
         _gridItems = new _SafeCls_58();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_6543 && _SafeStr_6543.parent != null && _SafeStr_6543.visible;
      }
      
      public function dispose() : void
      {
         _windowManager = null;
         _avatarRenderer = null;
         _roomEngine = null;
         _SafeStr_7240 = null;
         _SafeStr_6558 = null;
         _SafeStr_6543 = null;
         _disposed = true;
      }
      
      public function update() : void
      {
         if(!_SafeStr_4000)
         {
            return;
         }
         updateGrid();
         updatePreview(_SafeStr_6922);
         updateContainerVisibility();
      }
      
      public function removeItem(param1:int) : void
      {
         if(!_SafeStr_4000)
         {
            return;
         }
         var _loc2_:BotGridItem = _gridItems.remove(param1) as BotGridItem;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_7020.removeGridItem(_loc2_.window);
         if(_SafeStr_6922 == _loc2_)
         {
            _SafeStr_6922 = null;
            selectFirst();
         }
      }
      
      public function addItem(param1:_SafeCls_2050) : void
      {
         if(!_SafeStr_4000)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         if(_gridItems.getValue(param1.id) != null)
         {
            return;
         }
         var _loc2_:BotGridItem = new BotGridItem(this,param1,_windowManager,_SafeStr_7240,_SafeStr_6558.isUnseen(param1.id));
         if(_loc2_ != null)
         {
            _SafeStr_7020.addGridItem(_loc2_.window);
            _gridItems.add(param1.id,_loc2_);
            if(_SafeStr_6922 == null)
            {
               selectFirst();
            }
         }
      }
      
      public function placeItemToRoom(param1:int, param2:Boolean = false) : void
      {
         _SafeStr_6558.placeItemToRoom(param1,param2);
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         if(!_SafeStr_4000)
         {
            init();
         }
         if(_SafeStr_6543 == null)
         {
            return null;
         }
         if(_SafeStr_6543.disposed)
         {
            return null;
         }
         return _SafeStr_6543;
      }
      
      public function setSelectedGridItem(param1:BotGridItem) : void
      {
         if(!_SafeStr_4000)
         {
            return;
         }
         if(_SafeStr_6922 != null)
         {
            _SafeStr_6922.setSelected(false);
         }
         _SafeStr_6922 = param1;
         if(_SafeStr_6922 != null)
         {
            _SafeStr_6922.setSelected(true);
         }
         updatePreview(param1);
      }
      
      public function updateState() : void
      {
         var _loc1_:int = 0;
         if(!_SafeStr_4000)
         {
            return;
         }
         var _loc2_:_SafeCls_58 = _SafeStr_6558.items;
         if(!_SafeStr_6558.isListInitialized())
         {
            _loc1_ = 1;
         }
         else if(!_loc2_ || _loc2_.length == 0)
         {
            _loc1_ = 2;
         }
         else
         {
            _loc1_ = 3;
         }
         if(_SafeStr_8156 == _loc1_)
         {
            return;
         }
         _SafeStr_8156 = _loc1_;
         updateContainerVisibility();
         if(_SafeStr_8156 == 3)
         {
            updateGrid();
            updatePreview();
         }
      }
      
      public function getGridItemImage(param1:_SafeCls_2050) : BitmapData
      {
         return getItemImage(param1,3,false,"h");
      }
      
      public function getItemImage(param1:_SafeCls_2050, param2:int, param3:Boolean, param4:String) : BitmapData
      {
         var _loc5_:BitmapData = null;
         var _loc6_:_SafeCls_5991 = _avatarRenderer.createAvatarImage(param1.figure,param4,param1.gender,this);
         _loc6_.setDirection("full",param2);
         if(param3)
         {
            _loc5_ = _loc6_.getCroppedImage("full");
         }
         else
         {
            _loc5_ = _loc6_.getCroppedImage("head");
         }
         _loc6_.dispose();
         return _loc5_;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(disposed)
         {
            return;
         }
         for each(var _loc2_ in _gridItems)
         {
            if(_loc2_.data.figure == param1)
            {
               _loc2_.setImage(getGridItemImage(_loc2_.data));
            }
         }
      }
      
      private function selectFirst() : void
      {
         if(_gridItems == null || _gridItems.length == 0)
         {
            updatePreview();
            return;
         }
         setSelectedGridItem(_gridItems.getWithIndex(0));
      }
      
      public function selectById(param1:int) : void
      {
         setSelectedGridItem(_gridItems.getValue(param1));
      }
      
      private function updateGrid() : void
      {
         var _loc4_:int = 0;
         var _loc3_:BotGridItem = null;
         if(_SafeStr_6543 == null)
         {
            return;
         }
         var _loc1_:Array = _gridItems.getKeys();
         var _loc2_:Array = _SafeStr_6558.items ? _SafeStr_6558.items.getKeys() : [];
         _SafeStr_7020.lock();
         for each(_loc4_ in _loc1_)
         {
            if(_loc2_.indexOf(_loc4_) == -1)
            {
               removeItem(_loc4_);
            }
         }
         for each(_loc4_ in _loc2_)
         {
            if(_loc1_.indexOf(_loc4_) == -1)
            {
               addItem(_SafeStr_6558.items.getValue(_loc4_));
            }
            _loc3_ = _gridItems.getValue(_loc4_);
            _loc3_.setUnseen(_SafeStr_6558.isUnseen(_loc4_));
         }
         _SafeStr_7020.unlock();
      }
      
      private function startPlacingHandler(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6922 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2050 = _SafeStr_6922.data;
         if(_loc2_ == null)
         {
            return;
         }
         placeItemToRoom(_loc2_.id);
      }
      
      private function windowEventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
      }
      
      private function updateContainerVisibility() : void
      {
         if(_SafeStr_6558.controller.currentCategoryId != "bots")
         {
            return;
         }
         var _loc1_:_SafeCls_5986 = _SafeStr_6558.controller.view.loadingContainer;
         var _loc3_:_SafeCls_5986 = _SafeStr_6558.controller.view.emptyContainer;
         var _loc4_:_SafeCls_5959 = _SafeStr_6543.findChildByName("grid");
         var _loc2_:_SafeCls_5959 = _SafeStr_6543.findChildByName("preview_container");
         switch(_SafeStr_8156 - 1)
         {
            case 0:
               if(_loc1_)
               {
                  _loc1_.visible = true;
               }
               if(_loc3_)
               {
                  _loc3_.visible = false;
               }
               _loc4_.visible = false;
               _loc2_.visible = false;
               break;
            case 1:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc3_)
               {
                  _loc3_.visible = true;
               }
               _loc4_.visible = false;
               _loc2_.visible = false;
               break;
            case 2:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc3_)
               {
                  _loc3_.visible = false;
               }
               _loc4_.visible = true;
               _loc2_.visible = true;
         }
      }
      
      private function updatePreview(param1:BotGridItem = null) : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         _SafeStr_8845 = -1;
         if(param1 == null || param1.data == null)
         {
            var _loc3_:BitmapData = new BitmapData(1,1);
            var _loc11_:String = "";
            var _loc13_:String = "";
            var _loc10_:Boolean = false;
         }
         else
         {
            var _loc4_:_SafeCls_2050 = param1.data;
            _loc11_ = _loc4_.name;
            _loc13_ = null.motto;
            _loc3_ = getItemImage(null,4,true,"h");
            _loc10_ = true;
         }
         var _loc9_:_SafeCls_6139 = _SafeStr_6543.findChildByName("preview_image") as _SafeCls_6139;
         if(_loc9_ != null)
         {
            var _loc5_:BitmapData = new BitmapData(_loc9_.width,_loc9_.height);
            _loc5_.fillRect(_loc5_.rect,0);
            null.copyPixels(null,null.rect,new Point(null.width / 2 - null.width / 2,null.height / 2 - null.height / 2));
            _loc9_.bitmap = null;
         }
         null.dispose();
         var _loc6_:ITextWindow = _SafeStr_6543.findChildByName("bot_name") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = null;
         }
         _loc6_ = _SafeStr_6543.findChildByName("bot_description") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = null;
         }
         var _loc8_:Boolean = false;
         var _loc12_:Boolean = false;
         if(_SafeStr_6558.roomSession != null)
         {
            _loc8_ = _SafeStr_6558.roomSession.areBotsAllowed;
            _loc12_ = _SafeStr_6558.roomSession.isRoomOwner;
         }
         var _loc2_:String = "";
         if(!_loc12_)
         {
            if(_loc8_)
            {
               _loc2_ = "${inventory.bots.allowed}";
            }
            else
            {
               _loc2_ = "${inventory.bots.forbidden}";
            }
         }
         _loc6_ = _SafeStr_6543.findChildByName("preview_info") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = _loc2_;
         }
         var _loc7_:_SafeCls_5973 = _SafeStr_6543.findChildByName("place_button") as _SafeCls_5973;
         if(_loc7_ != null)
         {
            _loc7_.disable();
         }
      }
      
      private function addUnseenItemSymbols() : void
      {
      }
      
      private function init() : void
      {
         _SafeStr_6543 = _SafeStr_6558.controller.view.getView("bots");
         _SafeStr_6543.visible = false;
         _SafeStr_6543.procedure = windowEventHandler;
         addUnseenItemSymbols();
         _SafeStr_7020 = _SafeStr_6543.findChildByName("grid") as IItemGridWindow;
         var _loc1_:_SafeCls_5973 = _SafeStr_6543.findChildByName("place_button") as _SafeCls_5973;
         var _loc2_:_SafeCls_6139 = _SafeStr_6543.findChildByName("preview_image") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_DOWN",startPlacingHandler);
         }
         updatePreview();
         updateState();
         selectFirst();
         _SafeStr_4000 = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_2050 = "_-a1F"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4301 = "_-82z"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_1726 = "_-02y"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_6922 = "_-e1Y"
 * @identifier _SafeStr_7020 = "_-R1i"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_8156 = "_-42h"
 * @identifier _SafeStr_8845 = "_-01r"
 */
