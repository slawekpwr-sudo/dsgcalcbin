.class Lcom/yanhua/femv2/adapter/ViewPagerAdapter$1;
.super Ljava/lang/Object;
.source "ViewPagerAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/adapter/ViewPagerAdapter;->instantiateItem(Landroid/view/View;I)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/adapter/ViewPagerAdapter;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/adapter/ViewPagerAdapter;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/ViewPagerAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/ViewPagerAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 73
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/ViewPagerAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/ViewPagerAdapter;

    invoke-static {v0}, Lcom/yanhua/femv2/adapter/ViewPagerAdapter;->access$000(Lcom/yanhua/femv2/adapter/ViewPagerAdapter;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/yanhua/femv2/activity/SelectDeviceActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/ViewPagerAdapter$1;->this$0:Lcom/yanhua/femv2/adapter/ViewPagerAdapter;

    invoke-static {v0}, Lcom/yanhua/femv2/adapter/ViewPagerAdapter;->access$000(Lcom/yanhua/femv2/adapter/ViewPagerAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
