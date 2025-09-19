.class Lorg/apache/tools/ant/types/resources/Sort$SortedBag$MutableInt;
.super Ljava/lang/Object;
.source "Sort.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/Sort$SortedBag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MutableInt"
.end annotation


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/types/resources/Sort$SortedBag;

.field private value:I


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/types/resources/Sort$SortedBag;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/Sort$SortedBag$MutableInt;->this$0:Lorg/apache/tools/ant/types/resources/Sort$SortedBag;

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lorg/apache/tools/ant/types/resources/Sort$SortedBag$MutableInt;->value:I

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/Sort$SortedBag;Lorg/apache/tools/ant/types/resources/Sort$1;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/resources/Sort$SortedBag$MutableInt;-><init>(Lorg/apache/tools/ant/types/resources/Sort$SortedBag;)V

    return-void
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/types/resources/Sort$SortedBag$MutableInt;)I
    .locals 0

    .line 48
    iget p0, p0, Lorg/apache/tools/ant/types/resources/Sort$SortedBag$MutableInt;->value:I

    return p0
.end method

.method static synthetic access$108(Lorg/apache/tools/ant/types/resources/Sort$SortedBag$MutableInt;)I
    .locals 2

    .line 48
    iget v0, p0, Lorg/apache/tools/ant/types/resources/Sort$SortedBag$MutableInt;->value:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/apache/tools/ant/types/resources/Sort$SortedBag$MutableInt;->value:I

    return v0
.end method
