.class final Lcom/yanhua/femv2/fragment/RongYunMainFragment$MyViewPagerAdapter;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "RongYunMainFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/fragment/RongYunMainFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "MyViewPagerAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongYunMainFragment;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/fragment/RongYunMainFragment;Landroid/support/v4/app/FragmentManager;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment$MyViewPagerAdapter;->this$0:Lcom/yanhua/femv2/fragment/RongYunMainFragment;

    .line 85
    invoke-direct {p0, p2}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment$MyViewPagerAdapter;->this$0:Lcom/yanhua/femv2/fragment/RongYunMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->access$100(Lcom/yanhua/femv2/fragment/RongYunMainFragment;)[Landroid/support/v4/app/Fragment;

    move-result-object v0

    array-length v0, v0

    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment$MyViewPagerAdapter;->this$0:Lcom/yanhua/femv2/fragment/RongYunMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->access$100(Lcom/yanhua/femv2/fragment/RongYunMainFragment;)[Landroid/support/v4/app/Fragment;

    move-result-object v0

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongYunMainFragment$MyViewPagerAdapter;->this$0:Lcom/yanhua/femv2/fragment/RongYunMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;->access$200(Lcom/yanhua/femv2/fragment/RongYunMainFragment;)[Ljava/lang/String;

    move-result-object v0

    aget-object p1, v0, p1

    return-object p1
.end method
