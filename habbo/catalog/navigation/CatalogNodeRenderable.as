package com.sulake.habbo.catalog.navigation
{
   import _SafePkg_168._SafeCls_1668;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class CatalogNodeRenderable extends CatalogNode
   {
      
      private static const ITEM_SELECTION_COLOR:Number = 4294967295;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6620:IItemListWindow;
      
      private var _isOpen:Boolean = false;
      
      private var _active:Boolean;
      
      private var _itemNormalColor:uint;
      
      private var _itemSelectedEtchingColor:uint;
      
      public function CatalogNodeRenderable(param1:_SafeCls_5957, param2:_SafeCls_1668, param3:int, param4:_SafeCls_6031)
      {
         super(param1,param2,param3,param4);
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
      
      override public function get isOpen() : Boolean
      {
         return _isOpen;
      }
      
      override public function get visible() : Boolean
      {
         return true;
      }
      
      override public function dispose() : void
      {
         if(_isOpen)
         {
            close();
            deactivate();
         }
         _window = null;
         _SafeStr_6620 = null;
         super.dispose();
      }
      
      public function addToList(param1:IItemListWindow, param2:Boolean = true) : void
      {
         if(_window == null)
         {
            createWindow();
            setInactiveLook();
         }
         param1.addListItem(_window);
         if(isBranch)
         {
            if(_SafeStr_6620 == null)
            {
               createChildList();
            }
            param1.addListItem(_SafeStr_6620);
            refreshChildren();
         }
         param1.arrangeListItems();
      }
      
      public function removeFromList(param1:IItemListWindow) : void
      {
         param1.removeListItem(_window);
         if(isBranch)
         {
            param1.removeListItem(_SafeStr_6620);
         }
      }
      
      override public function activate() : void
      {
         setActiveLook();
         _active = true;
      }
      
      override public function deactivate() : void
      {
         setInactiveLook();
         _active = false;
      }
      
      override public function open() : void
      {
         showChildren();
         _isOpen = true;
         if(isBranch && _window != null)
         {
            var _loc1_:_SafeCls_5959 = _window.findChildByTag("DOWNBTN");
         }
      }
      
      override public function close() : void
      {
         removeChildren();
         _isOpen = false;
         if(isBranch && _window != null)
         {
            var _loc1_:_SafeCls_5959 = _window.findChildByTag("DOWNBTN");
         }
      }
      
      private function refreshChildren() : void
      {
         var _loc1_:CatalogNodeRenderable = null;
         if(_SafeStr_6620 == null)
         {
            return;
         }
         for each(var _loc2_ in children)
         {
            _loc1_ = _loc2_ as CatalogNodeRenderable;
            if(_loc1_ != null)
            {
               if(_loc1_.visible)
               {
                  _loc1_.addToList(_SafeStr_6620);
                  _loc1_.setInactiveLook();
               }
               else
               {
                  _loc1_.removeFromList(_SafeStr_6620);
               }
            }
         }
         _SafeStr_6620.arrangeListItems();
      }
      
      private function showChildren() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(_SafeStr_6620 == null)
         {
            createChildList();
         }
         for each(var _loc3_ in children)
         {
            if(_loc3_.visible)
            {
               (_loc3_ as CatalogNodeRenderable).addToList(_SafeStr_6620);
            }
         }
         if(_SafeStr_6620 != null)
         {
            _SafeStr_6620.visible = true;
            _loc1_ = 0;
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_6620.numListItems)
            {
               if(_SafeStr_6620.getListItemAt(_loc2_).visible)
               {
                  _loc1_++;
               }
               _loc2_++;
            }
            _SafeStr_6620.height = _loc1_ * 21;
         }
      }
      
      private function removeChildren() : void
      {
         for each(var _loc1_ in children)
         {
            if(_loc1_.visible)
            {
               (_loc1_ as CatalogNodeRenderable).removeFromList(_SafeStr_6620);
            }
         }
         if(_SafeStr_6620 != null)
         {
            _SafeStr_6620.height = 0;
            _SafeStr_6620.visible = false;
            _SafeStr_6620.x = 0;
         }
      }
      
      private function createChildList() : void
      {
         _SafeStr_6620 = navigator.listTemplate.clone() as IItemListWindow;
         removeChildren();
      }
      
      private function createWindow() : void
      {
         _window = navigator.getItemTemplate(depth).clone() as _SafeCls_5986;
         var _loc2_:ITextWindow = _window.findChildByTag("ITEM_TITLE") as ITextWindow;
         var _loc1_:_SafeCls_5959 = _window.findChildByTag("DOWNBTN");
         if(_loc2_ != null)
         {
            _loc2_.caption = localization;
            _itemNormalColor = _loc2_.textColor;
            _itemSelectedEtchingColor = _loc2_.etchingColor;
         }
         var _loc3_:_SafeCls_5959 = _window.findChildByTag("SELECTION_HILIGHT");
         if(_loc3_)
         {
            _loc3_.visible = false;
         }
         if(_loc1_ != null)
         {
            _loc1_.visible = !isLeaf;
         }
         IStaticBitmapWrapperWindow(_window.findChildByName("icon")).assetUri = navigator.catalog.imageGalleryHost + iconName + ".png";
         if(navigator.isDeepHierarchy)
         {
            if(depth == 1)
            {
               _window.findChildByName("icon").visible = false;
               _window.findChildByTag("ITEM_TITLE").x = 0;
            }
            if(depth > 3)
            {
               _window.findChildByName("icon").visible = true;
               _window.findChildByName("icon").x = 15 + 6 * (depth - 3);
               _window.findChildByTag("ITEM_TITLE").x = 42 + 6 * (depth - 3);
            }
         }
         _window.addEventListener("WME_CLICK",onButtonClicked);
         _window.addEventListener("WME_OVER",onOver);
         _window.addEventListener("WME_OUT",onOut);
         if(_loc1_ != null)
         {
            _loc1_.addEventListener("WME_CLICK",onButtonClicked);
         }
      }
      
      private function onOut(param1:WindowMouseEvent) : void
      {
         if(!_active)
         {
            setInactiveLook();
         }
      }
      
      private function onOver(param1:WindowMouseEvent) : void
      {
         if(!_active)
         {
            setActiveLook();
         }
      }
      
      private function setInactiveLook() : void
      {
         var _loc1_:ITextWindow = null;
         var _loc2_:_SafeCls_5959 = null;
         if(_window != null)
         {
            _loc1_ = _window.findChildByTag("SELECTION_COLOR") as ITextWindow;
            if(_loc1_ != null)
            {
               _loc1_.textColor = _itemNormalColor;
               _loc1_.etchingColor = 0;
            }
            _loc2_ = _window.findChildByTag("SELECTION_HILIGHT");
            if(_loc2_ != null)
            {
               _loc2_.visible = false;
            }
         }
      }
      
      private function setActiveLook() : void
      {
         var _loc1_:ITextWindow = null;
         var _loc2_:_SafeCls_5986 = null;
         if(_window != null)
         {
            _loc1_ = _window.findChildByTag("SELECTION_COLOR") as ITextWindow;
            if(_loc1_ != null)
            {
               _loc1_.textColor = 4294967295;
               _loc1_.etchingColor = _itemSelectedEtchingColor;
            }
            _loc2_ = _window.findChildByTag("SELECTION_HILIGHT") as _SafeCls_5986;
            if(_loc2_ != null)
            {
               _loc2_.visible = true;
            }
         }
      }
      
      private function onButtonClicked(param1:WindowMouseEvent) : void
      {
         navigator.activateNode(this);
      }
      
      public function updateChildListHeight() : void
      {
         var _loc2_:int = 0;
         if(_SafeStr_6620 == null)
         {
            return;
         }
         _SafeStr_6620.height = 0;
         if(_SafeStr_6620 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_6620.numListItems)
            {
               if(_SafeStr_6620.getListItemAt(_loc2_).visible)
               {
                  _SafeStr_6620.height += _SafeStr_6620.getListItemAt(_loc2_).height;
               }
               _loc2_++;
            }
         }
         var _loc1_:CatalogNodeRenderable = parent as CatalogNodeRenderable;
         if(_loc1_)
         {
            _loc1_.updateChildListHeight();
         }
      }
      
      override public function get offsetV() : int
      {
         return _window.y + 21;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1668 = "_-n1J"
 * @identifier _SafeCls_5957 = "_-Z1B"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6031 = "_-Cr"
 * @identifier _SafePkg_168 = "_-41m"
 * @identifier _SafeStr_6620 = "_-G28"
 */
