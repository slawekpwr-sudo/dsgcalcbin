.class public Lio/rong/imkit/activity/FileManagerActivity;
.super Lio/rong/imkit/RongBaseActivity;
.source "FileManagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final ALL_AUDIO_FILES:I = 0x3

.field private static final ALL_FILE_FILES:I = 0x1

.field private static final ALL_OTHER_FILES:I = 0x4

.field private static final ALL_RAM_FILES:I = 0x5

.field private static final ALL_SD_FILES:I = 0x6

.field private static final ALL_VIDEO_FILES:I = 0x2

.field private static final FILE_TRAVERSE_TYPE_ONE:I = 0xc8

.field private static final FILE_TRAVERSE_TYPE_TWO:I = 0xc9

.field private static final REQUEST_FOR_SELECTED_FILES:I = 0x2da

.field private static final ROOT_DIR:I = 0x64

.field private static final SD_CARD_ROOT_DIR:I = 0x65


# instance fields
.field private mAudioTextView:Landroid/widget/TextView;

.field private mFileTextView:Landroid/widget/TextView;

.field private mMobileMemoryTextView:Landroid/widget/TextView;

.field private mOtherTextView:Landroid/widget/TextView;

.field private mPath:[Ljava/lang/String;

.field private mSDCardLinearLayout:Landroid/widget/LinearLayout;

.field private mSDCardOneLinearLayout:Landroid/widget/LinearLayout;

.field private mSDCardPath:Ljava/lang/String;

.field private mSDCardPathOne:Ljava/lang/String;

.field private mSDCardPathTwo:Ljava/lang/String;

.field private mSDCardTextView:Landroid/widget/TextView;

.field private mSDCardTwoLinearLayout:Landroid/widget/LinearLayout;

.field private mVideoTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lio/rong/imkit/RongBaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    const/16 p2, 0x2da

    if-ne p1, p2, :cond_0

    if-eqz p3, :cond_0

    const-string p1, "selectedFiles"

    .line 147
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Ljava/util/HashSet;

    .line 148
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string p3, "sendSelectedFiles"

    .line 149
    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 150
    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/activity/FileManagerActivity;->setResult(ILandroid/content/Intent;)V

    .line 151
    invoke-virtual {p0}, Lio/rong/imkit/activity/FileManagerActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 93
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lio/rong/imkit/activity/FileListActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 94
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mFileTextView:Landroid/widget/TextView;

    const/16 v2, 0xc8

    const/16 v3, 0x64

    const-string v4, "fileTraverseType"

    const-string v5, "fileFilterType"

    const-string v6, "rootDirType"

    if-ne p1, v1, :cond_0

    .line 95
    invoke-virtual {v0, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 96
    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 97
    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 99
    :cond_0
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mVideoTextView:Landroid/widget/TextView;

    if-ne p1, v1, :cond_1

    .line 100
    invoke-virtual {v0, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, 0x2

    .line 101
    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 102
    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 104
    :cond_1
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mAudioTextView:Landroid/widget/TextView;

    if-ne p1, v1, :cond_2

    .line 105
    invoke-virtual {v0, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, 0x3

    .line 106
    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 107
    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 109
    :cond_2
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mOtherTextView:Landroid/widget/TextView;

    if-ne p1, v1, :cond_3

    .line 110
    invoke-virtual {v0, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, 0x4

    .line 111
    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 112
    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 115
    :cond_3
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mMobileMemoryTextView:Landroid/widget/TextView;

    const/16 v2, 0xc9

    if-ne p1, v1, :cond_4

    .line 116
    invoke-virtual {v0, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, 0x5

    .line 117
    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 118
    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 120
    :cond_4
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardTextView:Landroid/widget/TextView;

    const-string v3, "rootDir"

    const/4 v7, 0x6

    const/16 v8, 0x65

    if-ne p1, v1, :cond_5

    .line 121
    invoke-virtual {v0, v6, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 122
    invoke-virtual {v0, v5, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 123
    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 124
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardPath:Ljava/lang/String;

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    :cond_5
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardOneLinearLayout:Landroid/widget/LinearLayout;

    if-ne p1, v1, :cond_6

    .line 127
    invoke-virtual {v0, v6, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 128
    invoke-virtual {v0, v5, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 129
    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 130
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardPathOne:Ljava/lang/String;

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 133
    :cond_6
    iget-object v1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardTwoLinearLayout:Landroid/widget/LinearLayout;

    if-ne p1, v1, :cond_7

    .line 134
    invoke-virtual {v0, v6, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 135
    invoke-virtual {v0, v5, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 136
    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 137
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardPathTwo:Ljava/lang/String;

    invoke-virtual {v0, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_7
    const/16 p1, 0x2da

    .line 140
    invoke-virtual {p0, v0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 53
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    sget p1, Lio/rong/imkit/R$layout;->rc_ac_file_manager:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->setContentView(I)V

    .line 56
    sget p1, Lio/rong/imkit/R$id;->rc_ac_tv_file_manager_file:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mFileTextView:Landroid/widget/TextView;

    .line 57
    sget p1, Lio/rong/imkit/R$id;->rc_ac_tv_file_manager_video:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mVideoTextView:Landroid/widget/TextView;

    .line 58
    sget p1, Lio/rong/imkit/R$id;->rc_ac_tv_file_manager_audio:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mAudioTextView:Landroid/widget/TextView;

    .line 59
    sget p1, Lio/rong/imkit/R$id;->rc_ac_tv_file_manager_picture:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mOtherTextView:Landroid/widget/TextView;

    .line 60
    sget p1, Lio/rong/imkit/R$id;->rc_ac_tv_file_manager_mobile_memory:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mMobileMemoryTextView:Landroid/widget/TextView;

    .line 61
    sget p1, Lio/rong/imkit/R$id;->rc_ac_tv_file_manager_SD_card:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardTextView:Landroid/widget/TextView;

    .line 62
    sget p1, Lio/rong/imkit/R$id;->rc_ac_ll_sd_card:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardLinearLayout:Landroid/widget/LinearLayout;

    .line 63
    sget p1, Lio/rong/imkit/R$id;->rc_ac_ll_sd_card_one:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardOneLinearLayout:Landroid/widget/LinearLayout;

    .line 64
    sget p1, Lio/rong/imkit/R$id;->rc_ac_ll_sd_card_two:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardTwoLinearLayout:Landroid/widget/LinearLayout;

    .line 66
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mFileTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mVideoTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mAudioTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mOtherTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mMobileMemoryTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardOneLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardTwoLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    sget p1, Lio/rong/imkit/R$id;->rc_action_bar_title:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 76
    sget v0, Lio/rong/imkit/R$string;->rc_ac_file_send_preview:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 78
    invoke-static {p0}, Lio/rong/imkit/utils/FileTypeUtils;->getExternalStorageDirectories(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mPath:[Ljava/lang/String;

    .line 79
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mPath:[Ljava/lang/String;

    array-length p1, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 80
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 81
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mPath:[Ljava/lang/String;

    aget-object p1, p1, v1

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardPath:Ljava/lang/String;

    .line 83
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mPath:[Ljava/lang/String;

    array-length v2, p1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 84
    aget-object v2, p1, v1

    iput-object v2, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardPathOne:Ljava/lang/String;

    .line 85
    aget-object p1, p1, v0

    iput-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardPathTwo:Ljava/lang/String;

    .line 86
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardOneLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 87
    iget-object p1, p0, Lio/rong/imkit/activity/FileManagerActivity;->mSDCardTwoLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method
