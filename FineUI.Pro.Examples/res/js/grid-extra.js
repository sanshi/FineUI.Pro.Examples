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
    const label = document.createElement('span');
    label.textContent = value;
    label.setAttribute('data-qtip', F.htmlEncode(value));
    return label;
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

function createGridTextInput(value, params, options) {
    const input = document.createElement('input');
    input.type = 'text';
    input.id = getGridInputName(params, options.id);
    input.name = getGridInputName(params, options.id);
    input.defaultValue = value == null ? '' : value;
    input.setAttribute('tabindex', options.tabIndex == null ? params.rowIndex + 10 : options.tabIndex);
    input.className = options.cssClass;
    input.style.width = options.width;
    return input;
}

// 用浏览器输入控件展示选择项，后台直接读取表单值，无需为每行创建 ASP.NET 控件。
// 性别值既支持原始的 0/1，也支持已经转换的“男/女”；兴趣爱好保留逗号分隔的标识符。
function createGridChoiceInput(value, params, options) {
    var name = getGridInputName(params, options.id);
    var gender = String(value) === '1' || value === '男' ? '男' : '女';
    if (options.type === 'DropDownList') {
        var select = document.createElement('select');
        select.id = name;
        select.name = name;
        select.className = options.cssClass;
        // 表格会先把渲染结果转成 HTML，第三个参数把初始选项保存在 selected 属性中。
        for (const text of ['男', '女']) {
            select.add(new Option(text, text, text === gender, text === gender));
        }
        return select;
    }

    var container = document.createElement('span');
    container.className = options.cssClass;
    var choices = options.type === 'CheckBoxList'
        ? [['reading', '读书'], ['basketball', '篮球'], ['travel', '旅游'], ['movie', '电影'], ['music', '音乐']]
        : [['男', '男'], ['女', '女']];
    var selected = String(value || '').split(',');
    choices.forEach(function (choice) {
        var checkbox = options.type === 'CheckBoxList';
        var input = document.createElement('input');
        input.type = checkbox ? 'checkbox' : 'radio';
        input.name = name;
        input.defaultValue = choice[0];
        var isSelected = checkbox ? selected.indexOf(choice[0]) >= 0 : gender === choice[0];
        if (isSelected) {
            input.setAttribute('checked', 'checked');
        }
        const label = document.createElement('label');
        label.append(input, document.createTextNode(choice[1]));
        container.append(label);
    });
    return container;
}
