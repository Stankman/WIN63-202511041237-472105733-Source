package com.sulake.habbo.inventory.effects
{
   import _SafePkg_294._SafeCls_293;
   import _SafePkg_294._SafeCls_1214;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory._SafeCls_5974;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   
   public class EffectsModel implements IInventoryModel
   {
      
      public static const FILTER_NONE:int = -1;
      
      public static const FILTER_INCLUDE_INACTIVE:int = 0;
      
      public static const FILTER_INCLUDE_ACTIVE:int = 1;
      
      private var _SafeStr_2452:HabboInventory;
      
      private var _SafeStr_6543:EffectsView;
      
      private var _SafeStr_2412:Array;
      
      private var _assets:_SafeCls_55;
      
      private var _communication:_SafeCls_59;
      
      private var _SafeStr_8682:EffectListProxy;
      
      private var _SafeStr_8541:EffectListProxy;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7298:int = -1;
      
      public function EffectsModel(param1:HabboInventory, param2:_SafeCls_4295, param3:_SafeCls_59, param4:_SafeCls_55, param5:_SafeCls_52)
      {
         super();
         _SafeStr_2452 = param1;
         _SafeStr_2412 = [];
         _assets = param4;
         _communication = param3;
         _SafeStr_8682 = new EffectListProxy(this,1);
         _SafeStr_8541 = new EffectListProxy(this,0);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get lastActivatedEffect() : int
      {
         return _SafeStr_7298;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeStr_2452 = null;
            if(_SafeStr_6543 != null)
            {
               _SafeStr_6543.dispose();
            }
            if(_SafeStr_8682 != null)
            {
               _SafeStr_8682.dispose();
               _SafeStr_8682 = null;
            }
            if(_SafeStr_8541 != null)
            {
               _SafeStr_8541.dispose();
               _SafeStr_8541 = null;
            }
            _disposed = true;
         }
      }
      
      public function requestInitialization() : void
      {
      }
      
      public function categorySwitch(param1:String) : void
      {
      }
      
      public function addEffect(param1:Effect, param2:Boolean = true) : void
      {
         var _loc4_:BitmapDataAsset = null;
         var _loc3_:Effect = getEffect(param1.type);
         if(_loc3_ != null)
         {
            _loc3_.amountInInventory++;
         }
         else
         {
            _loc4_ = BitmapDataAsset(_assets.getAssetByName("fx_icon_" + param1.type + "_png"));
            if(_loc4_ != null)
            {
               param1.iconImage = BitmapData(_loc4_.content);
            }
            _SafeStr_2412.push(param1);
         }
         if(param2)
         {
            refreshViews();
         }
      }
      
      private function getEffect(param1:int) : Effect
      {
         var _loc3_:int = 0;
         var _loc2_:Effect = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2412.length)
         {
            _loc2_ = _SafeStr_2412[_loc3_];
            if(_loc2_.type == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      private function removeEffect(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Effect = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2412.length)
         {
            _loc2_ = _SafeStr_2412[_loc3_];
            if(_loc2_.type == param1)
            {
               _SafeStr_2412.splice(_loc3_,1);
               refreshViews();
               return;
            }
            _loc3_++;
         }
      }
      
      public function refreshViews() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.updateListViews();
            _SafeStr_6543.updateActionView();
         }
      }
      
      public function requestEffectActivated(param1:int) : void
      {
         _SafeStr_2452.communication.connection.send(new _SafeCls_293(param1));
      }
      
      public function setEffectActivated(param1:int) : void
      {
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            stopUsingAllEffects(false,false);
            _loc2_.isActive = true;
            _loc2_.isInUse = true;
            refreshViews();
         }
      }
      
      public function useEffect(param1:int) : void
      {
         stopUsingAllEffects(false,false,true);
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ == null)
         {
            return;
         }
         if(!_loc2_.isActive)
         {
            requestEffectActivated(_loc2_.type);
         }
         if(_loc2_.isInUse == false)
         {
            _loc2_.isInUse = true;
            _SafeStr_2452.communication.connection.send(new _SafeCls_1214(param1));
            _SafeStr_7298 = param1;
            refreshViews();
         }
      }
      
      public function stopUsingEffect(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:Effect = getEffect(param1);
         if(_loc3_ != null)
         {
            if(_loc3_.isInUse == true)
            {
               _loc3_.isInUse = false;
               if(param2)
               {
                  _SafeStr_2452.communication.connection.send(new _SafeCls_1214(-1));
                  _SafeStr_7298 = -1;
               }
               refreshViews();
            }
         }
      }
      
      public function stopUsingAllEffects(param1:Boolean = true, param2:Boolean = true, param3:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Effect = null;
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_2412.length)
         {
            _loc4_ = _SafeStr_2412[_loc5_];
            _loc4_.isInUse = false;
            _loc5_++;
         }
         if(param1)
         {
            _SafeStr_2452.communication.connection.send(new _SafeCls_1214(-1));
         }
         if(param2)
         {
            refreshViews();
         }
         if(param3)
         {
            _SafeStr_7298 = -1;
         }
      }
      
      public function toggleEffectSelected(param1:int) : void
      {
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            if(_loc2_.isSelected)
            {
               setEffectDeselected(param1);
            }
            else
            {
               setEffectSelected(param1);
            }
            refreshViews();
         }
      }
      
      public function getEffectInterface(param1:int) : _SafeCls_5974
      {
         return getEffect(param1) as _SafeCls_5974;
      }
      
      public function setEffectSelected(param1:int) : void
      {
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            setAllEffectsDeselected(false);
            _loc2_.isSelected = true;
            refreshViews();
         }
      }
      
      public function setEffectDeselected(param1:int) : void
      {
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            _loc2_.isSelected = false;
            refreshViews();
         }
      }
      
      private function setAllEffectsDeselected(param1:Boolean = true) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Effect = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2412.length)
         {
            _loc2_ = _SafeStr_2412[_loc3_];
            _loc2_.isSelected = false;
            _loc3_++;
         }
         if(param1)
         {
            refreshViews();
         }
      }
      
      public function getSelectedEffect(param1:int = -1) : Effect
      {
         var _loc4_:int = 0;
         var _loc3_:Effect = null;
         var _loc2_:Array = getEffects(param1);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.isSelected)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getEffects(param1:int = -1) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Effect = null;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_2412.length)
         {
            _loc3_ = _SafeStr_2412[_loc4_];
            if(_loc3_.isActive && param1 == 1 || !_loc3_.isActive && param1 == 0 || param1 == -1)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function setEffectExpired(param1:int) : void
      {
         _SafeStr_7298 = -1;
         var _loc2_:Effect = getEffect(param1);
         if(_loc2_ != null)
         {
            if(_loc2_.amountInInventory > 1)
            {
               _loc2_.setOneEffectExpired();
               refreshViews();
            }
            else
            {
               removeEffect(_loc2_.type);
            }
         }
      }
      
      public function getItemInIndex(param1:int, param2:int = -1) : Effect
      {
         var _loc3_:Array = getEffects(param2);
         if(param1 < 0 || param1 >= _loc3_.length)
         {
            return null;
         }
         return _loc3_[param1];
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         return _SafeStr_6543 ? _SafeStr_6543.getWindowContainer() : null;
      }
      
      public function closingInventoryView() : void
      {
      }
      
      public function subCategorySwitch(param1:String) : void
      {
      }
      
      public function reactivateLastEffect() : void
      {
         if(_SafeStr_7298 != -1)
         {
            useEffect(_SafeStr_7298);
         }
      }
      
      public function updateView() : void
      {
         if(_SafeStr_6543 && !_SafeStr_6543.disposed)
         {
            _SafeStr_6543.updateListViews();
            _SafeStr_6543.updateActionView();
         }
      }
      
      public function selectItemById(param1:String) : void
      {
         setEffectSelected(int(param1));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_293 = "_-XO"
 * @identifier _SafeCls_1214 = "_-x1i"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5974 = "_-yz"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_294 = "_-h1K"
 * @identifier _SafeStr_2412 = "_-Cc"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7298 = "_-U1A"
 * @identifier _SafeStr_8541 = "_-tb"
 * @identifier _SafeStr_8682 = "_-l1Z"
 */
