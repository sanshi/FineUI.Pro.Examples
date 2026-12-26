// Pro 普通列示例专用的渲染和输入辅助函数，按页面需要加载。
// 这些函数配合 Pro 的行命令与表单回发，不作为其它端的公共资源分发。

// 保留由页面自己的点击处理器执行的编辑、删除动作。
// 去掉框架行命令标记，避免自定义点击之外又触发一次行命令。
function renderClientAction(value, params, command) {
    const template = document.createElement('template');
    template.innerHTML = value;
    const link = template.content.firstElementChild;
    link.classList.remove('f-grid-command');
    link.querySelectorAll('img').forEach(element => element.classList.add('f-grid-imagefield'));
    return link;
}

// 动态列仍显示普通文本，同时保留悬停时查看完整专业名称的提示。
function renderMajorText(value, params) {
    const text = F.htmlEncode(value);
    return `<span data-qtip="${text}">${text}</span>`;
}

// 禁用的复选框仍展示当前值，但不能通过点击或单元格编辑修改。
function renderDisabledCheck(value, params) {
    params.cellCls = 'f-state-disabled f-grid-cell-uneditable';
    return value;
}

// 复选框点击后已同步行数据，按列标识符读取当前状态并交给后台。
// columnIds 指定需要提交的复选框列；selectedOnly 为 false 时读取当前页过滤结果中的全部业务行（包括折叠后代）。
// 行号和姓名随状态一起提交，后台直接展示即可；使用数组保留选择顺序，避免数字 ID 对象键被重新排序。
function getGridCheckRows(grid, columnIds, selectedOnly) {
    if (grid.cellEditing) {
        grid.saveEdit();
    }
    const rows = [];
    function appendRow(row, rowNumber) {
        const values = {
            id: row.id,
            rowNumber: rowNumber,
            name: row.values.Name,
            gender: parseInt(row.values.Gender, 10)
        };
        columnIds.forEach(columnId => {
            values[columnId] = row.values[columnId];
        });
        rows.push(values);
    }

    // 按本页业务行的顺序编号。仅提交选中行时，在本页内按用户的选择顺序返回结果。
    if (selectedOnly === false) {
        grid.forEachPageRow((row, index) => {
            appendRow(row, index + 1);
        });
    } else {
        const rowNumbers = new Map();
        grid.forEachPageRow((row, index) => {
            rowNumbers.set(row.id, index + 1);
        });
        grid.getSelectedRows(true).forEach(row => {
            if (rowNumbers.has(row.id)) {
                appendRow(row, rowNumbers.get(row.id));
            }
        });
    }
    return rows;
}

// 批量勾选通过更新接口同步行数据、图标和开关文字，不新增编辑修改记录。
function setGridCheckColumns(grid, rowIds, columnIds, isChecked) {
    rowIds.forEach(function (rowId) {
        columnIds.forEach(function (columnId) {
            // 对象中的键是列 ID，可用同一种写法更新一个或多个单元格。
            // API：https://fineui.com/js/api/FineUI.Grid.html#updateCellValue
            grid.updateCellValue(rowId, {
                [columnId]: isChecked
            }, true);
        });
    });
}

// 工具栏和右键菜单复用同一套批量勾选逻辑，只处理当前选中的行。
function setSelectedCheckColumns(gridId, columnIds, isChecked) {
    var grid = F(gridId);
    setGridCheckColumns(grid, grid.getSelectedRows(), columnIds, isChecked);
}

// 在普通渲染列中创建原生输入框。名称包含表格、行 ID 和输入框 ID，
// 例如 Grid1_101_tbxGroupName，回发时即使行被排序，也能准确取得这一行的输入值。
function getGridInputName(params, inputId) {
    return params.grid.id + '_' + params.rowData.id + '_' + inputId;
}

// 输入值和名称放在带引号的属性中分别编码。姓名 A&B 或带双引号的原文回发时保持不变。
function getGridTextInputHtml(value, params, options) {
    const name = F.htmlEncode(getGridInputName(params, options.id));
    const tabIndex = options.tabIndex ?? params.rowIndex + 10;
    const text = F.htmlEncode(value ?? '');

    return `<input type="text" id="${name}" name="${name}" value="${text}"
        tabindex="${F.htmlEncode(tabIndex)}" class="${F.htmlEncode(options.cssClass)}"
        style="width: ${F.htmlEncode(options.width)};">`;
}

// 选择项的初始状态写入 selected 或 checked 属性，表格将字符串插入页面后即可直接提交。
// 性别支持 0/1 和“男/女”。爱好使用逗号分隔的值，例如 reading,music 会选中两项。
function getGridChoiceInputHtml(value, params, options) {
    const name = F.htmlEncode(getGridInputName(params, options.id));
    const cssClass = F.htmlEncode(options.cssClass);
    const gender = String(value) === '1' || value === '男' ? '男' : '女';

    if (options.type === 'DropDownList') {
        return `<select id="${name}" name="${name}" class="${cssClass}">
            <option value="男"${gender === '男' ? ' selected' : ''}>男</option>
            <option value="女"${gender === '女' ? ' selected' : ''}>女</option>
        </select>`;
    }

    const multiple = options.type === 'CheckBoxList';
    const type = multiple ? 'checkbox' : 'radio';
    const choices = multiple
        ? [['reading', '读书'], ['basketball', '篮球'], ['travel', '旅游'], ['movie', '电影'], ['music', '音乐']]
        : [['男', '男'], ['女', '女']];
    const selected = multiple ? String(value ?? '').split(',') : [gender];

    const labels = choices.map(([key, text]) => {
        const checked = selected.includes(key) ? ' checked' : '';
        return `<label><input type="${type}" name="${name}" value="${key}"${checked}>${text}</label>`;
    });
    return `<span class="${cssClass}">${labels.join('')}</span>`;
}
