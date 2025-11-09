package com.sulake.core.runtime
{
   import com.sulake.core.utils.profiler.ProfilerAgent;
   
   public interface _SafeCls_1433
   {
      
      function getProfilerAgentForReceiver(param1:_SafeCls_75) : ProfilerAgent;
      
      function getProfilerAgentsInArray() : Array;
      
      function addStartEventListener(param1:Function) : void;
      
      function addStopEventListener(param1:Function) : void;
      
      function removeStartEventListener(param1:Function) : void;
      
      function removeStopEventListener(param1:Function) : void;
      
      function gc() : void;
      
      function get numAssetLibraryInstances() : uint;
      
      function get numBitmapAssetInstances() : uint;
      
      function get numAllocatedBitmapDataBytes() : uint;
      
      function get numTrackedBitmapDataInstances() : uint;
      
      function get numTrackedBitmapDataBytes() : uint;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_1433 = "_-OC"
 */
