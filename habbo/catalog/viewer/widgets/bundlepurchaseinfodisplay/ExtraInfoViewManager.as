package com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.BundlePurchaseExtraInfoWidget;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.listitem.ExtraInfoBonusAchievementItem;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.listitem.ExtraInfoBonusBadgeItem;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.listitem.ExtraInfoBundlesInfoItem;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.listitem.ExtraInfoDiscountValueItem;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.listitem.ExtraInfoPromoItem;
   
   public class ExtraInfoViewManager implements _SafeCls_47, _SafeCls_75
   {
      
      private static const SLIDE_ANIMATION_LENGTH:Number = 0.5;
      
      private static const MAX_ANIM_Y_OFFSET:int = 28;
      
      private var _SafeStr_6541:BundlePurchaseExtraInfoWidget;
      
      private var _catalog:HabboCatalog;
      
      private var _items:_SafeCls_58;
      
      private var _SafeStr_9654:int = 0;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7618:Number = 0;
      
      public function ExtraInfoViewManager(param1:BundlePurchaseExtraInfoWidget, param2:HabboCatalog)
      {
         super();
         _SafeStr_6541 = param1;
         _catalog = param2;
         _items = new _SafeCls_58();
         _catalog.registerUpdateReceiver(this,10);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set disposed(param1:Boolean) : void
      {
         _disposed = param1;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            _catalog.removeUpdateReceiver(this);
            _SafeStr_6541 = null;
            _catalog = null;
            for each(var _loc1_ in _items)
            {
               _loc1_.dispose();
            }
            _items = null;
            disposed = true;
         }
      }
      
      public function clear() : void
      {
         while(_SafeStr_6541.window.numChildren > 0)
         {
            _SafeStr_6541.window.removeChildAt(0);
         }
         for each(var _loc1_ in _items)
         {
            _loc1_.dispose();
         }
         _items = new _SafeCls_58();
         render();
      }
      
      public function addItem(param1:ExtraInfoItemData) : int
      {
         var _loc3_:int = _SafeStr_9654++;
         switch(param1.type)
         {
            case 0:
               var _loc2_:ExtraInfoListItem = new ExtraInfoPromoItem(_SafeStr_6541,_loc3_,param1,_catalog);
               break;
            case 1:
               _loc2_ = new ExtraInfoBundlesInfoItem(_SafeStr_6541,_loc3_,param1,_catalog);
               break;
            case 2:
               _loc2_ = new ExtraInfoDiscountValueItem(_loc3_,param1,_catalog);
               break;
            case 3:
               _loc2_ = new ExtraInfoBonusBadgeItem(_loc3_,param1,_catalog);
               break;
            case 4:
               _loc2_ = new ExtraInfoBonusAchievementItem(_loc3_,param1);
         }
         null.creationSeconds = _SafeStr_7618;
         _items.add(_loc3_,null);
         var _loc4_:_SafeCls_5959 = null.getRenderedWindow();
         _loc4_.width = _SafeStr_6541.window.width;
         _SafeStr_6541.window.addChild(_loc4_);
         sortWindows();
         render();
         return null.id;
      }
      
      public function removeItem(param1:int) : void
      {
         var _loc2_:ExtraInfoListItem = getItem(param1);
         if(_loc2_)
         {
            _loc2_.removalSeconds = _SafeStr_7618;
            if(_loc2_.alignment == 2)
            {
               reallyRemoveItem(_loc2_.id);
            }
            render();
         }
      }
      
      public function getItem(param1:int) : ExtraInfoListItem
      {
         return ExtraInfoListItem(_items.getValue(param1));
      }
      
      private function reallyRemoveItem(param1:int) : void
      {
         var _loc2_:ExtraInfoListItem = getItem(param1);
         _SafeStr_6541.window.removeChild(_loc2_.getRenderedWindow());
         _items.remove(param1);
      }
      
      private function calculateBounce(param1:Number, param2:Boolean = false) : Number
      {
         if(param2)
         {
            return 1 - Math.abs(Math.cos((_SafeStr_7618 - param1) / 0.5 * (3.141592653589793 / 2)));
         }
         return 1 - Math.abs(Math.sin((_SafeStr_7618 - param1) / 0.5 * (3.141592653589793 / 2)));
      }
      
      private function render() : void
      {
         var _loc5_:_SafeCls_5959 = null;
         var _loc4_:Number = NaN;
         var _loc3_:int = int(_SafeStr_6541.window.height);
         var _loc6_:Array = _items.getValues();
         for each(var _loc2_ in _loc6_)
         {
            _loc5_ = _loc2_.getRenderedWindow();
            _loc4_ = 0;
            if(_SafeStr_7618 - 0.5 <= _loc2_.creationSeconds)
            {
               _loc4_ = calculateBounce(_loc2_.creationSeconds);
            }
            if(_loc2_.isItemRemoved)
            {
               _loc4_ = calculateBounce(_loc2_.removalSeconds,true);
               if(_SafeStr_7618 > _loc2_.removalSeconds + 0.5)
               {
                  reallyRemoveItem(_loc2_.id);
                  break;
               }
            }
            if(_loc2_.alignment == 0)
            {
               _loc5_.y = 0;
               _loc5_.y -= _loc4_ * Math.min(_loc5_.height,28);
               var _loc1_:int = 0 + _loc5_.height;
            }
            else if(_loc2_.alignment == 1)
            {
               _loc5_.y = _loc3_ - _loc5_.height;
               _loc5_.y += _loc4_ * Math.min(_loc5_.height,28);
               _loc3_ -= _loc5_.height;
            }
            else if(_loc2_.alignment == 2)
            {
               _loc5_.y = 0;
            }
         }
      }
      
      private function sortWindows() : void
      {
         var _loc2_:int = _SafeStr_6541.window.numChildren - 1;
         for each(var _loc1_ in _items)
         {
            if(_loc1_.alwaysOnTop)
            {
               _SafeStr_6541.window.setChildIndex(_loc1_.getRenderedWindow(),_loc2_);
            }
         }
      }
      
      private function get isAnimationInProgress() : Boolean
      {
         return true;
      }
      
      public function update(param1:uint) : void
      {
         _SafeStr_7618 += param1 / 1000;
         if(isAnimationInProgress)
         {
            render();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7618 = "_-KB"
 * @identifier _SafeStr_9654 = "_-222"
 */
