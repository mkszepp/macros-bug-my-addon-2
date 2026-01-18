import { module, test } from 'qunit';
import { setupRenderingTest } from 'ember-qunit';
import { render } from '@ember/test-helpers';
import MyComponent from 'macros-bug-my-addon-1/components/my-component';

module('Integration | Component | macros-bug-my-addon-1', function (hooks) {
  setupRenderingTest(hooks);

  test('Test', async function (assert) {
    await render(<template><MyComponent /></template>);

    assert
      // @ts-expect-error Property 'element' does not exist on type 'TestContext'.
      // eslint-disable-next-line @typescript-eslint/no-unsafe-argument
      .dom(this.element)
      .hasText('true', 'Component has text true');
  });
});
