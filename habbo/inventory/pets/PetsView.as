package com.sulake.habbo.inventory.pets
{
   import _SafePkg_1391._SafeCls_1976;
   import _SafePkg_1391._SafeCls_1999;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar.pets.PetCustomPart;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class PetsView implements IInventoryView, _SafeCls_5993
   {
      
      private static const UNSEEN_SYMBOL_MARGIN:int = 4;
      
      private const STATE_NULL:int = 0;
      
      private const STATE_INITIALIZING:int = 1;
      
      private const STATE_EMPTY:int = 2;
      
      private const STATE_CONTENT:int = 3;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_6558:PetsModel;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7020:IItemGridWindow;
      
      private var _roomEngine:IRoomEngine;
      
      private var _gridItems:_SafeCls_58;
      
      private var _SafeStr_6922:PetsGridItem;
      
      private var _SafeStr_8156:int = 0;
      
      private var _SafeStr_8845:int;
      
      private var _SafeStr_4000:Boolean = false;
      
      public function PetsView(param1:PetsModel, param2:_SafeCls_4295, param3:_SafeCls_55, param4:IRoomEngine)
      {
         super();
         _SafeStr_6558 = param1;
         _SafeStr_7240 = param3;
         _windowManager = param2;
         _roomEngine = param4;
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
         if(!_disposed)
         {
            _windowManager = null;
            _SafeStr_6558 = null;
            _SafeStr_6543 = null;
            _disposed = true;
         }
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
      
      public function removePet(param1:int) : void
      {
         if(!_SafeStr_4000)
         {
            return;
         }
         var _loc2_:PetsGridItem = _gridItems.remove(param1) as PetsGridItem;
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
      
      public function addPet(param1:_SafeCls_1999) : void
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
         var _loc2_:PetsGridItem = new PetsGridItem(this,param1,_windowManager,_SafeStr_7240,_SafeStr_6558.isUnseen(param1.id));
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
      
      public function placePetToRoom(param1:int, param2:Boolean = false) : void
      {
         _SafeStr_6558.placePetToRoom(param1,param2);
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
      
      public function setSelectedGridItem(param1:PetsGridItem) : void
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
         var _loc2_:int = 0;
         if(!_SafeStr_4000)
         {
            return;
         }
         var _loc1_:_SafeCls_58 = _SafeStr_6558.pets;
         if(!_SafeStr_6558.isListInitialized())
         {
            _loc2_ = 1;
         }
         else if(!_loc1_ || _loc1_.length == 0)
         {
            _loc2_ = 2;
         }
         else
         {
            _loc2_ = 3;
         }
         if(_SafeStr_8156 == _loc2_)
         {
            return;
         }
         _SafeStr_8156 = _loc2_;
         updateContainerVisibility();
         if(_SafeStr_8156 == 3)
         {
            updateGrid();
            updatePreview();
         }
      }
      
      public function getPetImage(param1:_SafeCls_1999, param2:int, param3:Boolean, param4:PetsGridItem = null, param5:int = 64, param6:String = null) : BitmapData
      {
         var _loc9_:int = 0;
         var _loc10_:_SafeCls_1976 = param1.figureData;
         var _loc7_:BitmapData = null;
         var _loc8_:uint = parseInt(_loc10_.color,16);
         var _loc13_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc10_.customPartCount * 3)
         {
            _loc13_.push(new PetCustomPart(_loc10_.customParts[_loc9_],_loc10_.customParts[_loc9_ + 1],_loc10_.customParts[_loc9_ + 2]));
            _loc9_ += 3;
         }
         var _loc12_:_SafeCls_6123 = _roomEngine.getPetImage(_loc10_.typeId,_loc10_.paletteId,_loc8_,new Vector3d(param2 * 45),param5,this,param3,0,_loc13_,param6);
         if(_loc12_ != null)
         {
            _loc7_ = _loc12_.data;
            if(param4 != null)
            {
               param4.imageDownloadId = _loc12_.id;
            }
            else if(param3)
            {
               _SafeStr_8845 = _loc12_.id;
            }
         }
         if(_loc7_ == null)
         {
            _loc7_ = new BitmapData(30,30,false,4289374890);
         }
         return _loc7_;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(param1 == _SafeStr_8845)
         {
            updatePreview(_SafeStr_6922);
            return;
         }
         for each(var _loc3_ in _gridItems)
         {
            if(_loc3_.imageDownloadId == param1)
            {
               _loc3_.setPetImage(param2);
               return;
            }
         }
      }
      
      public function imageFailed(param1:int) : void
      {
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
         var _loc3_:PetsGridItem = null;
         if(_SafeStr_6543 == null)
         {
            return;
         }
         var _loc1_:Array = _gridItems.getKeys();
         var _loc2_:Array = _SafeStr_6558.pets ? _SafeStr_6558.pets.getKeys() : [];
         _SafeStr_7020.lock();
         for each(_loc4_ in _loc1_)
         {
            if(_loc2_.indexOf(_loc4_) == -1)
            {
               removePet(_loc4_);
            }
         }
         for each(_loc4_ in _loc2_)
         {
            if(_loc1_.indexOf(_loc4_) == -1)
            {
               addPet(_SafeStr_6558.pets.getValue(_loc4_));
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
         var _loc2_:_SafeCls_1999 = _SafeStr_6922.pet;
         if(_loc2_ == null)
         {
            return;
         }
         placePetToRoom(_loc2_.id);
      }
      
      private function updateContainerVisibility() : void
      {
         if(_SafeStr_6558.controller.currentCategoryId != "pets")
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
      
      private function updatePreview(param1:PetsGridItem = null) : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         _SafeStr_8845 = -1;
         if(param1 == null || param1.pet == null)
         {
            var _loc15_:BitmapData = new BitmapData(1,1);
            var _loc8_:String = "";
            var _loc7_:String = "";
            var _loc11_:Boolean = false;
         }
         else
         {
            var _loc16_:_SafeCls_1999 = param1.pet;
            _loc8_ = _loc16_.name;
            if(null.typeId == 16)
            {
               var _loc17_:int = 2;
               var _loc14_:Boolean = true;
               if(null.level >= 7)
               {
                  var _loc4_:String = "std";
               }
               else
               {
                  _loc4_ = "grw" + null.level;
               }
            }
            _loc15_ = getPetImage(null,4,true,null,64,null);
            _loc11_ = true;
         }
         var _loc10_:_SafeCls_6139 = _SafeStr_6543.findChildByName("preview_image") as _SafeCls_6139;
         if(_loc10_ != null)
         {
            var _loc3_:BitmapData = new BitmapData(_loc10_.width,_loc10_.height);
            null.fillRect(null.rect,0);
            null.copyPixels(null,null.rect,new Point(null.width / 2 - null.width / 2,null.height / 2 - null.height / 2));
            _loc10_.bitmap = null;
         }
         null.dispose();
         var _loc6_:ITextWindow = _SafeStr_6543.findChildByName("preview_text") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = null;
         }
         _loc6_ = _SafeStr_6543.findChildByName("preview_description") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = null;
         }
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = false;
         if(_SafeStr_6558.roomSession != null)
         {
            _loc12_ = _SafeStr_6558.roomSession.arePetsAllowed;
            _loc13_ = _SafeStr_6558.roomSession.isRoomOwner;
         }
         var _loc2_:String = "";
         if(!_loc13_)
         {
            if(_loc12_)
            {
               _loc2_ = "${inventory.pets.allowed}";
            }
            else
            {
               _loc2_ = "${inventory.pets.forbidden}";
            }
         }
         _loc6_ = _SafeStr_6543.findChildByName("preview_info") as ITextWindow;
         if(_loc6_ != null)
         {
            _loc6_.caption = _loc2_;
         }
         var _loc9_:_SafeCls_5973 = _SafeStr_6543.findChildByName("place_button") as _SafeCls_5973;
         if(_loc9_ != null)
         {
            _loc9_.disable();
         }
      }
      
      private function init() : void
      {
         _SafeStr_6543 = _SafeStr_6558.controller.view.getView("pets");
         _SafeStr_6543.visible = false;
         _SafeStr_7020 = _SafeStr_6543.findChildByName("grid") as IItemGridWindow;
         var _loc1_:_SafeCls_5973 = _SafeStr_6543.findChildByName("place_button") as _SafeCls_5973;
         var _loc2_:_SafeCls_6139 = _SafeStr_6543.findChildByName("preview_image") as _SafeCls_6139;
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_DOWN",startPlacingHandler);
         }
         updatePreview();
         updateState();
         _SafeStr_4000 = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_1976 = "_-D24"
 * @identifier _SafeCls_1999 = "_-nq"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafePkg_1391 = "_-mq"
 * @identifier _SafeStr_4000 = "_-31B"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_6922 = "_-e1Y"
 * @identifier _SafeStr_7020 = "_-R1i"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_8156 = "_-42h"
 * @identifier _SafeStr_8845 = "_-01r"
 */
