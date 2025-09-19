.class public Lcom/yanhua/femv2/xml/mode/Columns$XML;
.super Ljava/lang/Object;
.source "Columns.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/xml/mode/Columns;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "XML"
.end annotation


# static fields
.field public static final KEY_ATTR:Ljava/lang/String; = "attr"

.field public static final KEY_ITEM:Ljava/lang/String; = "item"

.field public static final KEY_N:Ljava/lang/String; = "N"

.field public static final KEY_PARENT:Ljava/lang/String; = "parent"

.field private static mColumns:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/xml/mode/Columns$XML;->mColumns:Ljava/util/ArrayList;

    .line 20
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$XML;->mColumns:Ljava/util/ArrayList;

    const-string v1, "parent"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$XML;->mColumns:Ljava/util/ArrayList;

    const-string v1, "item"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 22
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$XML;->mColumns:Ljava/util/ArrayList;

    const-string v1, "attr"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$XML;->mColumns:Ljava/util/ArrayList;

    const-string v1, "N"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getColumns()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 27
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$XML;->mColumns:Ljava/util/ArrayList;

    return-object v0
.end method
