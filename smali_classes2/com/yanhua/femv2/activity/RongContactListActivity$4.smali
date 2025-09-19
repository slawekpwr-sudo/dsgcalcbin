.class Lcom/yanhua/femv2/activity/RongContactListActivity$4;
.super Ljava/lang/Object;
.source "RongContactListActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/RongContactListActivity;->resortContactInfoByFirstChar(Ljava/util/List;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/yanhua/femv2/model/tech/ContactInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$4;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/yanhua/femv2/model/tech/ContactInfo;Lcom/yanhua/femv2/model/tech/ContactInfo;)I
    .locals 0

    .line 309
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getFirstChar()C

    move-result p1

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/ContactInfo;->getFirstChar()C

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 306
    check-cast p1, Lcom/yanhua/femv2/model/tech/ContactInfo;

    check-cast p2, Lcom/yanhua/femv2/model/tech/ContactInfo;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/activity/RongContactListActivity$4;->compare(Lcom/yanhua/femv2/model/tech/ContactInfo;Lcom/yanhua/femv2/model/tech/ContactInfo;)I

    move-result p1

    return p1
.end method
