package com.sulake.habbo.ui.widget.furniture.dimmer
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   
   public class DimmerViewColorGrid
   {
      
      private var _SafeStr_7302:IItemGridWindow;
      
      private var _SafeStr_6543:DimmerView;
      
      private var _colorCellXML:XML;
      
      private var _colorCellFrame:BitmapData;
      
      private var _SafeStr_8108:BitmapData;
      
      private var _SafeStr_7948:BitmapData;
      
      private var _SafeStr_6922:_SafeCls_5986;
      
      public function DimmerViewColorGrid(param1:DimmerView, param2:IItemGridWindow, param3:_SafeCls_4295, param4:_SafeCls_55)
      {
         super();
         _SafeStr_6543 = param1;
         _SafeStr_7302 = param2;
         storeAssets(param4);
         populate(param3);
      }
      
      public function dispose() : void
      {
         _SafeStr_6543 = null;
         _SafeStr_7302 = null;
         _colorCellXML = null;
         _colorCellFrame = null;
         _SafeStr_8108 = null;
         _SafeStr_7948 = null;
      }
      
      public function setSelectedColorIndex(param1:int) : void
      {
         if(_SafeStr_7302 == null)
         {
            return;
         }
         if(param1 < 0 || param1 >= _SafeStr_7302.numGridItems)
         {
            return;
         }
         select(_SafeStr_7302.getGridItemAt(param1) as _SafeCls_5986);
      }
      
      private function populate(param1:_SafeCls_4295) : void
      {
         if(_SafeStr_6543 == null || _SafeStr_7302 == null)
         {
            return;
         }
         populateColourGrid(param1);
      }
      
      private function select(param1:_SafeCls_5986) : void
      {
         var _loc2_:_SafeCls_5959 = null;
         if(_SafeStr_6922 != null)
         {
            _loc2_ = _SafeStr_6922.getChildByName("chosen");
            if(_loc2_ != null)
            {
               _loc2_.visible = false;
            }
         }
         _SafeStr_6922 = param1;
         _loc2_ = _SafeStr_6922.getChildByName("chosen");
         if(_loc2_ != null)
         {
            _loc2_.visible = true;
         }
      }
      
      private function populateColourGrid(param1:_SafeCls_4295) : void
      {
         var _loc7_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc5_:Number = NaN;
         _SafeStr_7302.destroyGridItems();
         _SafeStr_6922 = null;
         for each(var _loc10_ in colors)
         {
            var _loc4_:_SafeCls_5986 = param1.buildFromXML(_colorCellXML) as _SafeCls_5986;
            _loc4_.addEventListener("WME_CLICK",onClick);
            null.background = true;
            null.color = 4294967295;
            null.width = _colorCellFrame.width;
            null.height = _colorCellFrame.height;
            _SafeStr_7302.addGridItem(null);
            var _loc8_:_SafeCls_6139 = null.findChildByTag("BG_BORDER") as _SafeCls_6139;
            if(_loc8_ != null)
            {
               null.bitmap = new BitmapData(_colorCellFrame.width,_colorCellFrame.height,true,0);
               null.bitmap.copyPixels(_colorCellFrame,_colorCellFrame.rect,new Point(0,0));
            }
            var _loc14_:_SafeCls_6139 = null.findChildByTag("COLOR_IMAGE") as _SafeCls_6139;
            if(_loc14_ != null)
            {
               null.bitmap = new BitmapData(_SafeStr_8108.width,_SafeStr_8108.height,true,0);
               var _loc11_:uint = uint(_loc10_ >> 16 & 0xFF);
               var _loc3_:uint = uint(_loc10_ >> 8 & 0xFF);
               var _loc2_:uint = uint(_loc10_ >> 0 & 0xFF);
               _loc7_ = 0 / 255 * 1;
               _loc12_ = 0 / 255 * 1;
               _loc5_ = 0 / 255 * 1;
               var _loc13_:ColorTransform = new ColorTransform(_loc7_,_loc12_,_loc5_);
               var _loc6_:BitmapData = _SafeStr_8108.clone();
               _loc6_.colorTransform(_loc6_.rect,null);
               null.bitmap.copyPixels(null,null.rect,new Point(0,0));
            }
            var _loc9_:_SafeCls_6139 = null.findChildByTag("COLOR_CHOSEN") as _SafeCls_6139;
            if(_loc9_ != null)
            {
               null.bitmap = new BitmapData(_SafeStr_7948.width,_SafeStr_7948.height,true,16777215);
               null.bitmap.copyPixels(_SafeStr_7948,_SafeStr_7948.rect,new Point(0,0),null,null,true);
               null.visible = false;
            }
         }
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:int = _SafeStr_7302.getGridItemIndex(param1.target as _SafeCls_5959);
         setSelectedColorIndex(_loc2_);
         _SafeStr_6543.selectedColorIndex = _loc2_;
      }
      
      private function storeAssets(param1:_SafeCls_55) : void
      {
         var _loc2_:XmlAsset = null;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = XmlAsset(param1.getAssetByName("dimmer_color_chooser_cell"));
         _colorCellXML = XML(_loc2_.content);
         var _loc3_:BitmapDataAsset = BitmapDataAsset(param1.getAssetByName("dimmer_color_frame"));
         _colorCellFrame = BitmapData(null.content);
         _loc3_ = BitmapDataAsset(param1.getAssetByName("dimmer_color_button"));
         _SafeStr_8108 = BitmapData(null.content);
         _loc3_ = BitmapDataAsset(param1.getAssetByName("dimmer_color_selected"));
         _SafeStr_7948 = BitmapData(null.content);
      }
      
      private function get colors() : Array
      {
         if(_SafeStr_6543 == null)
         {
            return [];
         }
         return _SafeStr_6543.colors;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6922 = "_-e1Y"
 * @identifier _SafeStr_7302 = "_-e"
 * @identifier _SafeStr_7948 = "_-N1V"
 * @identifier _SafeStr_8108 = "_-t1x"
 */
