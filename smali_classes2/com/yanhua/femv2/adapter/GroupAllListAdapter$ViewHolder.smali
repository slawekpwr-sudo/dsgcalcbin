.class Lcom/yanhua/femv2/adapter/GroupAllListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "GroupAllListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/GroupAllListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field public count:Landroid/widget/TextView;

.field public groupName:Landroid/widget/TextView;

.field public groupState:Landroid/widget/TextView;

.field public iconDetail:Landroid/widget/ImageView;

.field public icon_img:Landroid/widget/ImageView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/adapter/GroupAllListAdapter$1;)V
    .locals 0

    .line 174
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/GroupAllListAdapter$ViewHolder;-><init>()V

    return-void
.end method
