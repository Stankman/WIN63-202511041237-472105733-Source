package com.sulake.habbo.inventory.effects
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.inventory.common.IThumbListDataProvider;
   import com.sulake.habbo.inventory.common.ThumbListManager;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class EffectsView implements IInventoryView
   {
      
      private var _windowManager:_SafeCls_4295;
      
      private var _SafeStr_7240:_SafeCls_55;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_6558:EffectsModel;
      
      private var _SafeStr_7604:ThumbListManager;
      
      private var _SafeStr_7609:ThumbListManager;
      
      private var _disposed:Boolean = false;
      
      public function EffectsView(param1:EffectsModel, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:IThumbListDataProvider, param6:IThumbListDataProvider)
      {
         super();
         _SafeStr_6558 = param1;
         _SafeStr_7240 = param3;
         _windowManager = param2;
         var _loc9_:IAsset = _SafeStr_7240.getAssetByName("inventory_effects_xml");
         var _loc7_:XmlAsset = XmlAsset(_loc9_);
         _SafeStr_6543 = _SafeCls_5986(_windowManager.buildFromXML(XML(_loc7_.content)));
         _SafeStr_6543.visible = false;
         _SafeStr_6543.procedure = windowEventProc;
         _SafeStr_7604 = new ThumbListManager(_SafeStr_7240,param5,"thumb_bg_png","thumb_bg_selected_png",getActiveThumbListImageWidth(),getActiveThumbListImageHeight());
         _SafeStr_7609 = new ThumbListManager(_SafeStr_7240,param6,"thumb_bg_png","thumb_bg_selected_png",getActiveThumbListImageWidth(),getActiveThumbListImageHeight());
         var _loc10_:_SafeCls_6139 = _SafeStr_6543.findChildByName("active_items_image") as _SafeCls_6139;
         _loc10_.procedure = activeThumbListEventProc;
         var _loc8_:_SafeCls_6139 = _SafeStr_6543.findChildByName("inactive_items_image") as _SafeCls_6139;
         _loc8_.procedure = inactiveThumbListEventProc;
         _SafeStr_6543.procedure = windowEventProc;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _windowManager = null;
            _SafeStr_6558 = null;
            _SafeStr_6543 = null;
            if(_SafeStr_7604 != null)
            {
               _SafeStr_7604.dispose();
               _SafeStr_7604 = null;
            }
            if(_SafeStr_7609 != null)
            {
               _SafeStr_7609.dispose();
               _SafeStr_7609 = null;
            }
            _disposed = true;
         }
      }
      
      public function getActiveThumbListImageWidth() : int
      {
         var _loc1_:_SafeCls_6139 = _SafeStr_6543.findChildByName("active_items_image") as _SafeCls_6139;
         if(_loc1_ == null)
         {
            return 0;
         }
         return _loc1_.width;
      }
      
      public function getActiveThumbListImageHeight() : int
      {
         var _loc1_:_SafeCls_6139 = _SafeStr_6543.findChildByName("active_items_image") as _SafeCls_6139;
         if(_loc1_ == null)
         {
            return 0;
         }
         return _loc1_.height;
      }
      
      public function getInactiveThumbListImageWidth() : int
      {
         var _loc1_:_SafeCls_6139 = _SafeStr_6543.findChildByName("inactive_items_image") as _SafeCls_6139;
         if(_loc1_ == null)
         {
            return 0;
         }
         return _loc1_.width;
      }
      
      public function getInactiveThumbListImageHeight() : int
      {
         var _loc1_:_SafeCls_6139 = _SafeStr_6543.findChildByName("inactive_items_image") as _SafeCls_6139;
         if(_loc1_ == null)
         {
            return 0;
         }
         return _loc1_.height;
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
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
      
      public function updateListViews() : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         if(_SafeStr_6543.disposed)
         {
            return;
         }
         _SafeStr_7609.updateImageFromList();
         _SafeStr_7604.updateImageFromList();
         var _loc2_:_SafeCls_6139 = _SafeStr_6543.findChildByName("inactive_items_image") as _SafeCls_6139;
         var _loc4_:BitmapData = _SafeStr_7609.getListImage();
         _loc2_.bitmap = _loc4_;
         _loc2_.width = _loc4_.width;
         _loc2_.height = _loc4_.height;
         _loc2_.invalidate();
         var _loc3_:_SafeCls_6139 = _SafeStr_6543.findChildByName("active_items_image") as _SafeCls_6139;
         var _loc1_:BitmapData = _SafeStr_7604.getListImage();
         _loc3_.bitmap = _loc1_;
         _loc3_.width = _loc1_.width;
         _loc3_.height = _loc1_.height;
         _loc3_.invalidate();
      }
      
      public function updateActionView() : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         if(_SafeStr_6543.disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_5973 = _SafeStr_6543.findChildByName("activateEffect_button") as _SafeCls_5973;
         var _loc3_:ITextWindow = _SafeStr_6543.findChildByName("effectDescriptionText") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc3_ == null)
         {
            return;
         }
         var _loc1_:Effect = _SafeStr_6558.getSelectedEffect(-1);
         if(_loc1_ == null)
         {
            _loc2_.disable();
            setEffectDescriptionImage(null);
            _loc3_.text = "${inventory.effects.defaultdescription}";
         }
         else if(_loc1_.isActive)
         {
            _loc2_.disable();
            setEffectDescriptionImage(_loc1_.iconImage);
            _loc3_.text = "${inventory.effects.active}";
            _windowManager.registerLocalizationParameter("inventory.effects.active","timeleft",convertSecondsToTime(_loc1_.secondsLeft));
            _windowManager.registerLocalizationParameter("inventory.effects.active","duration",convertSecondsToTime(_loc1_.duration));
            _windowManager.registerLocalizationParameter("inventory.effects.active","itemcount",String(_loc1_.amountInInventory));
         }
         else
         {
            _loc2_.enable();
            setEffectDescriptionImage(_loc1_.iconImage);
            _loc3_.text = "${inventory.effects.inactive}";
            _windowManager.registerLocalizationParameter("inventory.effects.inactive","duration",convertSecondsToTime(_loc1_.duration));
            _windowManager.registerLocalizationParameter("inventory.effects.inactive","itemcount",String(_loc1_.amountInInventory));
         }
      }
      
      private function setEffectDescriptionImage(param1:BitmapData) : void
      {
         if(_SafeStr_6543 == null)
         {
            return;
         }
         if(_SafeStr_6543.disposed)
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _SafeStr_6543.findChildByName("effectDescriptionImage") as _SafeCls_6139;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.bitmap == null)
         {
            _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,false);
         }
         if(param1 == null)
         {
            param1 = new BitmapData(_loc3_.width,_loc3_.height);
         }
         var _loc2_:Point = new Point((_loc3_.width - param1.width) / 2,(_loc3_.height - param1.height) / 2);
         _loc3_.bitmap.copyPixels(param1,param1.rect,_loc2_,null,null,false);
         _loc3_.invalidate();
      }
      
      private function convertSecondsToTime(param1:int) : String
      {
         var _loc2_:int = Math.floor(param1 / 60 / 60);
         var _loc4_:int = Math.floor((param1 - _loc2_ * 60 * 60) / 60);
         var _loc3_:int = param1 - _loc2_ * 60 * 60 - _loc4_ * 60;
         var _loc5_:String = "";
         if(_loc2_ > 0)
         {
            _loc5_ = _loc2_ + ":";
         }
         _loc5_ = _loc4_ < 10 ? _loc5_ + "0" + _loc4_ : _loc5_ + _loc4_;
         _loc5_ = _loc5_ + ":";
         return _loc3_ < 10 ? _loc5_ + "0" + _loc3_ : _loc5_ + _loc3_;
      }
      
      private function activeThumbListEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            var _loc3_:Point = new Point(WindowMouseEvent(param1).localX,WindowMouseEvent(param1).localY);
            var _loc5_:int = _SafeStr_7604.resolveIndexFromImageLocation(null);
            var _loc4_:Effect = _SafeStr_6558.getItemInIndex(0,1);
            if(_loc4_ != null)
            {
               _SafeStr_6558.toggleEffectSelected(null.type);
            }
         }
      }
      
      private function inactiveThumbListEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            var _loc3_:Point = new Point(WindowMouseEvent(param1).localX,WindowMouseEvent(param1).localY);
            var _loc5_:int = _SafeStr_7609.resolveIndexFromImageLocation(null);
            var _loc4_:Effect = _SafeStr_6558.getItemInIndex(0,0);
            if(_loc4_ != null)
            {
               _SafeStr_6558.toggleEffectSelected(null.type);
            }
         }
      }
      
      private function windowEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:Effect = null;
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "activateEffect_button")
            {
               _loc3_ = _SafeStr_6558.getSelectedEffect(0);
               if(_loc3_ != null)
               {
                  _SafeStr_6558.requestEffectActivated(_loc3_.type);
               }
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7240 = "_-825"
 * @identifier _SafeStr_7604 = "_-52D"
 * @identifier _SafeStr_7609 = "_-p1o"
 */
