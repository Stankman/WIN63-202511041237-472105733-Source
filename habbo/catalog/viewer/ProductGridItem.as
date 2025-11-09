package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IInteractiveWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.catalog.HabboCatalog;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class ProductGridItem implements _SafeCls_6141
   {
      
      public static const GRID_ITEM_BORDER:String = "bg";
      
      protected var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_7020:IItemGrid;
      
      protected var _icon:_SafeCls_6139;
      
      protected var _SafeStr_7935:_SafeCls_6139;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7028:Object;
      
      private var _catalog:HabboCatalog;
      
      public function ProductGridItem(param1:HabboCatalog)
      {
         _catalog = param1;
         super();
      }
      
      public function get view() : _SafeCls_5986
      {
         return _SafeStr_6543;
      }
      
      public function set grid(param1:IItemGrid) : void
      {
         _SafeStr_7020 = param1;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_7020 = null;
         _icon = null;
         _SafeStr_7935 = null;
         _catalog = null;
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      protected function get catalog() : HabboCatalog
      {
         return _catalog;
      }
      
      public function activate() : void
      {
         if(!_SafeStr_6543)
         {
            return;
         }
         if(_SafeStr_6543.findChildByTag("ITEM_HILIGHT"))
         {
            _SafeStr_6543.findChildByTag("ITEM_HILIGHT").visible = true;
         }
         else
         {
            _SafeStr_6543.getChildByName("bg").style = 0;
         }
      }
      
      public function deactivate() : void
      {
         if(!_SafeStr_6543)
         {
            return;
         }
         if(_SafeStr_6543.findChildByTag("ITEM_HILIGHT"))
         {
            _SafeStr_6543.findChildByTag("ITEM_HILIGHT").visible = false;
         }
         else
         {
            _SafeStr_6543.getChildByName("bg").style = 3;
         }
      }
      
      public function set view(param1:_SafeCls_5986) : void
      {
         if(!param1)
         {
            return;
         }
         _SafeStr_6543 = param1;
         _SafeStr_6543.procedure = eventProc;
         _SafeStr_7935 = _SafeStr_6543.findChildByName("image_wide") as _SafeCls_6139;
         if(_SafeStr_7935)
         {
            _SafeStr_6543.findChildByName("wide_container").visible = useWideView;
            _SafeStr_6543.findChildByName("small_container").visible = !useWideView;
            _SafeStr_6543.width = useWideView ? _SafeStr_6543.limits.maxWidth : int(_SafeStr_6543.limits.minWidth);
         }
         else
         {
            _SafeStr_7935 = _icon;
         }
         _icon = _SafeStr_6543.findChildByName("image") as _SafeCls_6139;
         if(_SafeStr_6543.findChildByTag("ITEM_HILIGHT"))
         {
            _SafeStr_6543.findChildByTag("ITEM_HILIGHT").visible = false;
         }
         var _loc2_:_SafeCls_5959 = _SafeStr_6543.findChildByName("multiContainer");
         if(_loc2_)
         {
            _loc2_.visible = false;
         }
      }
      
      protected function get useWideView() : Boolean
      {
         return false;
      }
      
      public function setDraggable(param1:Boolean) : void
      {
         if(_SafeStr_6543 as IInteractiveWindow && param1)
         {
            (_SafeStr_6543 as IInteractiveWindow).setMouseCursorForState(4,5);
            (_SafeStr_6543 as IInteractiveWindow).setMouseCursorForState(4 | 1,5);
         }
      }
      
      private function eventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:Boolean = false;
         if(param1.type == "WME_UP")
         {
            _SafeStr_7028 = null;
         }
         else if(param1.type == "WME_DOWN")
         {
            if(param2 == null)
            {
               return;
            }
            _SafeStr_7020.select(this,true);
            _SafeStr_7028 = param2;
         }
         else if(param1.type == "WME_OUT" && _SafeStr_7028 != null && _SafeStr_7028 == param2)
         {
            _loc3_ = _SafeStr_7020.startDragAndDrop(this);
            if(_loc3_)
            {
               _SafeStr_7028 = null;
            }
         }
         else if(param1.type == "WME_UP")
         {
            _SafeStr_7028 = null;
         }
         else if(param1.type == "WME_CLICK")
         {
            _SafeStr_7028 = null;
         }
         else if(param1.type == "WME_DOUBLE_CLICK")
         {
            _SafeStr_7028 = null;
         }
      }
      
      public function setIconImage(param1:BitmapData, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1 == null)
         {
            return;
         }
         var _loc5_:_SafeCls_6139 = targetIcon;
         if(_loc5_ != null && !_loc5_.disposed)
         {
            _loc3_ = (_loc5_.width - param1.width) / 2;
            _loc4_ = (_loc5_.height - param1.height) / 2;
            if(_loc5_.bitmap == null)
            {
               _loc5_.bitmap = new BitmapData(_loc5_.width,_loc5_.height,true,16777215);
            }
            else
            {
               _loc5_.bitmap.fillRect(_loc5_.bitmap.rect,16777215);
            }
            _loc5_.bitmap.copyPixels(param1,param1.rect,new Point(_loc3_,_loc4_),null,null,false);
            _loc5_.invalidate();
         }
         if(param2)
         {
            param1.dispose();
         }
      }
      
      protected function get targetIcon() : _SafeCls_6139
      {
         return useWideView ? _SafeStr_7935 : _icon;
      }
      
      protected function renderAvatarImage(param1:String, param2:_SafeCls_4502) : BitmapData
      {
         var _loc4_:_SafeCls_5991 = _catalog.avatarRenderManager.createAvatarImage(param1,"h",null,param2);
         var _loc3_:BitmapData = _loc4_.getCroppedImage("head",0.5);
         _loc4_.dispose();
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6141 = "_-z1f"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7020 = "_-R1i"
 * @identifier _SafeStr_7028 = "_-GE"
 * @identifier _SafeStr_7935 = "_-E2K"
 */
