.class public abstract Lio/rong/imkit/fragment/BaseSettingFragment;
.super Lio/rong/imkit/fragment/BaseFragment;
.source "BaseSettingFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field mCheckBox:Landroid/widget/CheckBox;

.field mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field mSettingItem:Landroid/widget/RelativeLayout;

.field mTargetId:Ljava/lang/String;

.field mTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lio/rong/imkit/fragment/BaseFragment;-><init>()V

    return-void
.end method


# virtual methods
.method protected getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 100
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method

.method protected getSwitchBtnStatus()Z
    .locals 1

    .line 125
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    return v0
.end method

.method protected getTargetId()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mTargetId:Ljava/lang/String;

    return-object v0
.end method

.method protected abstract initData()V
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 2

    .line 65
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mTextView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/BaseSettingFragment;->setTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/BaseSettingFragment;->setSwitchButtonEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 68
    invoke-virtual {p0}, Lio/rong/imkit/fragment/BaseSettingFragment;->setSwitchBtnVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v1, v0, :cond_0

    .line 69
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_0

    .line 70
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/fragment/BaseSettingFragment;->setSwitchBtnVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 71
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mCheckBox:Landroid/widget/CheckBox;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 73
    :cond_1
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mSettingItem:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    invoke-virtual {p0}, Lio/rong/imkit/fragment/BaseSettingFragment;->initData()V

    .line 78
    invoke-super {p0, p1}, Lio/rong/imkit/fragment/BaseFragment;->onActivityCreated(Landroid/os/Bundle;)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mSettingItem:Landroid/widget/RelativeLayout;

    if-ne p1, v0, :cond_0

    .line 85
    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/BaseSettingFragment;->onSettingItemClick(Landroid/view/View;)V

    goto :goto_0

    .line 86
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mCheckBox:Landroid/widget/CheckBox;

    if-ne p1, v0, :cond_1

    .line 87
    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/BaseSettingFragment;->toggleSwitch(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 33
    invoke-super {p0, p1}, Lio/rong/imkit/fragment/BaseFragment;->onCreate(Landroid/os/Bundle;)V

    .line 37
    invoke-virtual {p0}, Lio/rong/imkit/fragment/BaseSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 39
    invoke-virtual {p0}, Lio/rong/imkit/fragment/BaseSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 41
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/rong/imlib/model/Conversation$ConversationType;->valueOf(Ljava/lang/String;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 46
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    const-string v0, "targetId"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mTargetId:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 54
    sget p3, Lio/rong/imkit/R$layout;->rc_fragment_base_setting:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 55
    sget p2, Lio/rong/imkit/R$id;->rc_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mTextView:Landroid/widget/TextView;

    .line 56
    sget p2, Lio/rong/imkit/R$id;->rc_checkbox:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mCheckBox:Landroid/widget/CheckBox;

    .line 57
    sget p2, Lio/rong/imkit/R$id;->rc_setting_item:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    iput-object p2, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mSettingItem:Landroid/widget/RelativeLayout;

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 94
    invoke-super {p0}, Lio/rong/imkit/fragment/BaseFragment;->onDestroy()V

    .line 95
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onRestoreUI()V
    .locals 0

    .line 136
    invoke-virtual {p0}, Lio/rong/imkit/fragment/BaseSettingFragment;->initData()V

    return-void
.end method

.method protected abstract onSettingItemClick(Landroid/view/View;)V
.end method

.method protected setSwitchBtnStatus(Z)V
    .locals 1

    .line 121
    iget-object v0, p0, Lio/rong/imkit/fragment/BaseSettingFragment;->mCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method

.method protected abstract setSwitchBtnVisibility()I
.end method

.method protected abstract setSwitchButtonEnabled()Z
.end method

.method protected abstract setTitle()Ljava/lang/String;
.end method

.method protected abstract toggleSwitch(Z)V
.end method
