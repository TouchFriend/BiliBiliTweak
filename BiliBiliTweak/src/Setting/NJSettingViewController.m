//
//  NJSettingViewController.m
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/11/10.
//

#import "NJSettingViewController.h"
#import "View+MASAdditions.h"
#import "NJSettingSkullViewModel.h"
#import "NJSettingSkullTableViewCell.h"
#import "NJSettingBizHandler.h"
#import "NJSettingDefine.h"
#import "NJSettingSwitchTableViewCell.h"
#import "NJSettingArrowTableViewCell.h"
#import "NJSettingSeparatorHeaderView.h"

@interface NJSettingViewController () <
    UITableViewDelegate,
    UITableViewDataSource
>

@property (nonatomic, strong) UITableView *tableView;
/// 处理业务
@property (nonatomic, strong) NJSettingBizHandler *bizHandler;


@end

@implementation NJSettingViewController

#pragma mark - Life Cycle

- (void)viewDidLoad {
    [super viewDidLoad];

    [self setupUI];
    [self setupConstraints];
}

#pragma mark - UI

- (void)setupUI {
    self.title = @"插件";
    self.view.backgroundColor = UIColor.systemBackgroundColor;

    [self.view addSubview:self.tableView];
    
    self.bizHandler = [[NJSettingBizHandler alloc] initWithSettingViewController:self tableView:self.tableView];
    [self registerCell:self.tableView];
}

- (void)setupConstraints {
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

#pragma mark - Lazy Load

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] initWithFrame:CGRectZero
                                                  style:UITableViewStyleGrouped];

        _tableView.delegate = self;
        _tableView.dataSource = self;

        _tableView.backgroundColor = UIColor.systemGroupedBackgroundColor;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;

        _tableView.tableFooterView = [UIView new];
    }

    return _tableView;
}

#pragma mark - UITableViewDataSource

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [[self injectDatas] count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NJSettingSkullViewModel *viewModel = [self injectDatas][indexPath.row];
    NSString *reuseIdentifier = viewModel.cellId;
    NJSettingSkullTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseIdentifier
                                    forIndexPath:indexPath];
    cell.eventManager = self.bizHandler.eventManager;
    [cell bindViewModel:viewModel];
    return cell;
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    NJSettingSkullViewModel *viewModel = [self injectDatas][indexPath.row];
    [self.bizHandler handleBizWithViewModel:viewModel];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 44;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UIView *headerView = [tableView dequeueReusableHeaderFooterViewWithIdentifier:NJ_SEPARATOR_HEADER_ID];
    return headerView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 14;
}


#pragma mark - Private
// 注入的数据
- (NSArray<NJSettingSkullViewModel *> *)injectDatas {
    return self.bizHandler.injectDatas;
}

// 注册cell
- (void)registerCell:(UITableView *)tableView {
    // register cell
    [tableView registerClass:[NJSettingSwitchTableViewCell class] forCellReuseIdentifier:NJ_SWITCH_CELL_ID];
    [tableView registerClass:[NJSettingSkullTableViewCell class] forCellReuseIdentifier:NJ_COMMON_CELL_ID];
    [tableView registerClass:[NJSettingArrowTableViewCell class] forCellReuseIdentifier:NJ_ARROW_CELL_ID];
    
    // register Header
    [tableView registerClass:[NJSettingSeparatorHeaderView class] forHeaderFooterViewReuseIdentifier:NJ_SEPARATOR_HEADER_ID];
}

// 屏幕旋转
- (void)viewWillTransitionToSize:(CGSize)size withTransitionCoordinator:(id<UIViewControllerTransitionCoordinator>)coordinator {
    [[self.bizHandler shareManager] viewWillTransitionToSize:size withTransitionCoordinator:coordinator];
}


@end
