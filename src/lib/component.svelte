<script lang="ts">
  import { type DateRange } from "bits-ui";
  import { type Writable } from "svelte/store";

  type Props = {
    value: Writable<DateRange>;
  };

  let { value }: Props = $props();
</script>

<div>change me</div>
